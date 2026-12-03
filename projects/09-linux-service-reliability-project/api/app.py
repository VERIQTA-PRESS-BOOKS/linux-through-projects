#!/usr/bin/env python3

import json
import os
import socket
import sys
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

HOST = os.environ.get("VERIQTA_API_HOST", "127.0.0.1")
PORT = int(os.environ.get("VERIQTA_API_PORT", "8080"))
SERVICE_NAME = os.environ.get("VERIQTA_SERVICE_NAME", "veriqta-api")

START_TIME = time.time()


class Handler(BaseHTTPRequestHandler):
    def _send_json(self, status_code, payload):
        body = json.dumps(payload, indent=2).encode("utf-8")

        self.send_response(status_code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()

        self.wfile.write(body)

    def do_GET(self):
        if self.path == "/":
            self._send_json(
                200,
                {
                    "service": SERVICE_NAME,
                    "status": "running",
                    "hostname": socket.gethostname(),
                },
            )
            return

        if self.path == "/health":
            self._send_json(
                200,
                {
                    "service": SERVICE_NAME,
                    "status": "healthy",
                    "uptime_seconds": round(time.time() - START_TIME, 2),
                },
            )
            return

        if self.path == "/crash":
            self._send_json(
                200,
                {
                    "service": SERVICE_NAME,
                    "status": "intentional crash requested",
                },
            )

            sys.stdout.flush()
            sys.stderr.flush()

            os._exit(1)
            return

        self._send_json(
            404,
            {
                "error": "not found",
                "path": self.path,
            },
        )

    def log_message(self, format, *args):
        print(
            f'client={self.client_address[0]} '
            f'method={self.command} '
            f'path={self.path} '
            f'message="{format % args}"',
            flush=True,
        )


if __name__ == "__main__":
    print(
        f"Starting {SERVICE_NAME} on {HOST}:{PORT}",
        flush=True,
    )

    server = ThreadingHTTPServer((HOST, PORT), Handler)

    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        print(f"Stopping {SERVICE_NAME}", flush=True)
        server.server_close()
