#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "========================================================"
echo "          FUINHA MONITOR v4.1 (Linux / Fedora)          "
echo "========================================================"

if ! command -v python3 >/dev/null 2>&1; then
    echo "[ERRO] Python 3 não foi encontrado."
    exit 1
fi

if [ ! -d "$SCRIPT_DIR/.venv" ]; then
    echo "Criando ambiente virtual (.venv)..."
    python3 -m venv "$SCRIPT_DIR/.venv"
    "$SCRIPT_DIR/.venv/bin/pip" install --upgrade pip --quiet
    "$SCRIPT_DIR/.venv/bin/pip" install "customtkinter>=5.2.0" "psutil>=6.0.0" "pystray>=0.19.0" "Pillow>=10.0.0" --quiet
fi

echo "Iniciando o Fuinha..."
cd "$SCRIPT_DIR/ver3.0"
exec "$SCRIPT_DIR/.venv/bin/python" main.py
