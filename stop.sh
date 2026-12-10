#!/usr/bin/env bash
set -e

cd -- "$(dirname -- "$0")"
if [[ ! -s server.pid ]]; then
    echo "Сервер уже остановлен (server.pid отсутствует или пуст)."
    exit 0
fi

read -r pid < server.pid

kill -TERM "$pid"
