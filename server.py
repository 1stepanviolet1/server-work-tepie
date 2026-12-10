from pathlib import Path

from flask import Flask, abort, send_from_directory


app = Flask(__name__, static_folder=None)
REPOSITORIES = Path(__file__).resolve().parent.parent / "web"
LABS = {
    "lab1": REPOSITORIES / "web-lab1" / "web",
    "lab2": REPOSITORIES / "lab2" / "web",
}


@app.get("/web/<lab>", defaults={"filename": "index.html"}, strict_slashes=False)
@app.get("/web/<lab>/<path:filename>")
def lab_file(lab, filename):
    directory = LABS.get(lab)
    if directory is None:
        abort(404)
    return send_from_directory(directory, filename)
