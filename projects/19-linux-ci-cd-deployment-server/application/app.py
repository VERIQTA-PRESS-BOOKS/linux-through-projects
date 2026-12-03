from http.server import BaseHTTPRequestHandler, HTTPServer
import json
import os
import socket

HOST = "127.0.0.1"
PORT = int(os.getenv("PORT", "8000"))

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
VERSION_FILE = os.path.join(BASE_DIR, "VERSION")


def get_version():
    try:
        with open(VERSION_FILE, "r", encoding="utf-8") as file:
            return file.read().strip()
    except OSError:
        return "unknown"


class Handler(BaseHTTPRequestHandler):

    def send_json(self, status_code, payload):
        body = json.dumps(payload).encode("utf-8")

        self.send_response(status_code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()

        self.wfile.write(body)

    def do_GET(self):
        if self.path == "/":
            self.send_json(
                200,
                {
                    "application": "VERIQTA Release Portal",
                    "version": get_version(),
                    "hostname": socket.gethostname(),
                    "status": "running",
                },
            )
            return

        if self.path == "/health":
            self.send_json(
                200,
                {
                    "status": "ok",
                    "version": get_version(),
                },
            )
            return

        self.send_json(
            404,
            {
                "status": "not-found",
            },
        )

    def log_message(self, format, *args):
        print(
            "%s - - [%s] %s"
            % (
                self.client_address[0],
                self.log_date_time_string(),
                format % args,
            ),
            flush=True,
        )


if __name__ == "__main__":
    server = HTTPServer((HOST, PORT), Handler)

    print(
        f"VERIQTA Release Portal listening on {HOST}:{PORT}",
        flush=True,
    )

    server.serve_forever()
