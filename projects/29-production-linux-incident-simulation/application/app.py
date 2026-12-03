#!/usr/bin/env python3

import json
import os
import time
from datetime import datetime, timezone
from tempfile import NamedTemporaryFile
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

HOST = "0.0.0.0"
PORT = 8080
STATE_DIR = "/var/lib/orders-api"
LOG_FILE = "/var/log/orders-api/orders.log"

os.makedirs(STATE_DIR, exist_ok=True)


def timestamp():
    return datetime.now(timezone.utc).isoformat()


def write_log(message):
    with open(LOG_FILE, "a", encoding="utf-8") as log:
        log.write(f"{timestamp()} {message}\n")
        log.flush()
        os.fsync(log.fileno())


class Handler(BaseHTTPRequestHandler):

    def send_json(self, code, payload):
        body = json.dumps(payload).encode()

        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()

        self.wfile.write(body)

    def do_GET(self):

        start = time.monotonic()

        if self.path == "/health":
            try:
                with NamedTemporaryFile(
                    mode="w",
                    encoding="utf-8",
                    prefix=".health-write-",
                    dir=STATE_DIR,
                ) as test_file:
                    test_file.write(timestamp())
                    test_file.flush()
                    os.fsync(test_file.fileno())

                self.send_json(
                    200,
                    {
                        "status": "healthy",
                        "host": os.uname().nodename
                    }
                )

            except Exception as exc:
                self.send_json(
                    503,
                    {
                        "status": "unhealthy",
                        "error": str(exc)
                    }
                )

            return

        if self.path == "/orders":

            try:
                write_log(
                    f"request path=/orders "
                    f"client={self.client_address[0]}"
                )

                self.send_json(
                    200,
                    {
                        "orders": [
                            {"id": 1001, "status": "paid"},
                            {"id": 1002, "status": "processing"}
                        ]
                    }
                )

            except Exception as exc:
                self.send_json(
                    500,
                    {
                        "error": str(exc)
                    }
                )

            finally:
                duration = time.monotonic() - start

                try:
                    write_log(
                        f"request_complete "
                        f"path=/orders "
                        f"duration={duration:.6f}"
                    )
                except Exception:
                    pass

            return

        self.send_json(
            404,
            {"error": "not found"}
        )

    def log_message(self, format, *args):
        return


server = ThreadingHTTPServer(
    (HOST, PORT),
    Handler
)

write_log(
    f"orders-api starting host={HOST} port={PORT}"
)

server.serve_forever()
