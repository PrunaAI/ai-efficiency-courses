#!/bin/bash
set -e

# Install uv if not already installed
if ! command -v uv &> /dev/null; then
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.local/bin:$PATH"
fi

uv sync

echo "Setup complete! Activate the environment with:"
echo "source .venv/bin/activate"
