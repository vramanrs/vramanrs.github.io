#!/usr/bin/env python3
"""Start the portfolio preview from Finder or the terminal."""

from errno import EADDRINUSE
from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from tempfile import TemporaryDirectory
import webbrowser


class PreviewHandler(SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        super().end_headers()


def preview():
    root = Path(__file__).resolve().parent
    with TemporaryDirectory(prefix="raman-preview-") as directory:
        # Link the site files so edits appear on refresh and cv/ stays private.
        public = Path(directory)
        (public / "images").mkdir()
        for name in ("index.html", "style.css", "images/raman.png", "assets"):
            (public / name).symlink_to(root / name)

        handler = partial(PreviewHandler, directory=directory)
        try:
            server = ThreadingHTTPServer(("127.0.0.1", 4180), handler)
        except OSError as error:
            if error.errno != EADDRINUSE:
                raise
            print("Port 4180 is in use. Opening index.html directly.")
            webbrowser.open((root / "index.html").as_uri())
            return

        with server:
            url = "http://127.0.0.1:4180/"
            print(f"Preview at {url}  Press Control-C to stop.")
            webbrowser.open(url)
            try:
                server.serve_forever()
            except KeyboardInterrupt:
                pass


if __name__ == "__main__":
    preview()
