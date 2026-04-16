#!/usr/bin/env bash
set -euo pipefail

echo "Checking for Python 3.12..."

if ! command -v python3.12 >/dev/null 2>&1; then
  echo "Error: python3.12 not found."
  echo "Install it first, then re-run this script."
  exit 1
fi

if [ ! -d ".venv" ]; then
  echo "Creating virtual environment with Python 3.12..."
  python3.12 -m venv .venv
else
  echo ".venv already exists. Reusing it."
fi

# Activate venv
# shellcheck disable=SC1091
source .venv/bin/activate

echo "Upgrading pip..."
python -m pip install --upgrade pip

echo "Installing requirements.txt..."
pip install -r requirements.txt

if [ -f "requirements-dev.txt" ]; then
  echo "Installing requirements-dev.txt..."
  pip install -r requirements-dev.txt
fi

echo ""
echo "Setup complete."
python --version
echo "Python path: $(which python)"