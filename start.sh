#!/usr/bin/env bash
set -e

cd -- "$(dirname -- "$0")"
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/gunicorn --daemon --worker-class gevent --bind "0.0.0.0:${PORT:-80}" \
    --pid server.pid --error-logfile server.log server:app
