import os
from http.server import BaseHTTPRequestHandler, HTTPServer

VERSION = os.environ.get("APP_VERSION", "unknown")

class H(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.end_headers()
        self.wfile.write(f"Hello from {VERSION} (new release)\n".encode())
    def log_message(self, *a):
        pass

HTTPServer(("", 8080), H).serve_forever()
