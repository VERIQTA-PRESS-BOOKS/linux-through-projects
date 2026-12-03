#!/usr/bin/env python3

import json
import os
import socket
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

HOST = "0.0.0.0"
PORT = 8080


class Handler(BaseHTTPRequestHandler):

    def send_json(self, status, payload):
        body = json.dumps(payload).encode()

        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()

        self.wfile.write(body)

    def do_GET(self):

        if self.path == "/health":
            self.send_json(
                200,
                {
                    "status": "healthy",
                    "host": socket.gethostname()
                }
            )
            return

        if self.path == "/orders":
            self.send_json(
                200,
                {
                    "service": "commerce-api",
                    "host": socket.gethostname(),
                    "orders": [
                        {"id": 1001, "status": "paid"},
                        {"id": 1002, "status": "processing"}
                    ]
                }
            )
            return

        self.send_json(404, {"error": "not found"})

    def log_message(self, fmt, *args):
        print(
            "%s - %s" %
            (self.address_string(), fmt % args),
            flush=True
        )


server = ThreadingHTTPServer((HOST, PORT), Handler)
server.serve_forever()
