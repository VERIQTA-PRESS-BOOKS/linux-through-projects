from flask import Flask, jsonify
import os
import socket
import uuid
import psycopg

app = Flask(__name__)

DB_HOST = os.environ.get("DB_HOST", "db01")
DB_NAME = os.environ.get("DB_NAME", "veriqta")
DB_USER = os.environ.get("DB_USER", "veriqta_app")
DB_PASSWORD = os.environ["DB_PASSWORD"]


def connection():
    return psycopg.connect(
        host=DB_HOST,
        dbname=DB_NAME,
        user=DB_USER,
        password=DB_PASSWORD,
        connect_timeout=3,
    )


@app.get("/health")
def health():
    try:
        with connection() as conn:
            with conn.cursor() as cur:
                cur.execute("SELECT pg_is_in_recovery(), now()")
                recovery, database_time = cur.fetchone()

        return jsonify(
            status="healthy",
            application_host=socket.gethostname(),
            database_host=DB_HOST,
            database_in_recovery=recovery,
            database_time=database_time.isoformat(),
        ), 200

    except Exception as exc:
        return jsonify(
            status="unhealthy",
            application_host=socket.gethostname(),
            database_host=DB_HOST,
            error=str(exc),
        ), 503


@app.post("/event")
def create_event():
    event_uuid = str(uuid.uuid4())

    with connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                """
                INSERT INTO recovery_events
                    (event_uuid, source_host, message)
                VALUES (%s, %s, %s)
                RETURNING id, created_at
                """,
                (
                    event_uuid,
                    socket.gethostname(),
                    "DR_VALIDATION_EVENT",
                ),
            )

            event_id, created_at = cur.fetchone()

    return jsonify(
        id=event_id,
        event_uuid=event_uuid,
        created_at=created_at.isoformat(),
    ), 201


@app.get("/events")
def events():
    with connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                """
                SELECT id, event_uuid, created_at, source_host, message
                FROM recovery_events
                ORDER BY id DESC
                LIMIT 20
                """
            )

            rows = cur.fetchall()

    return jsonify([
        {
            "id": row[0],
            "event_uuid": str(row[1]),
            "created_at": row[2].isoformat(),
            "source_host": row[3],
            "message": row[4],
        }
        for row in rows
    ])


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=8000)
