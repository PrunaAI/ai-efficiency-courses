#!/bin/bash
set -euo pipefail

# Install UV if not already installed
if ! command -v uv &> /dev/null; then
    echo "Installing UV..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    # The installer puts uv in ~/.local/bin (older versions used ~/.cargo/bin)
    if [ -f "$HOME/.local/bin/env" ]; then
        source "$HOME/.local/bin/env"
    elif [ -f "$HOME/.cargo/env" ]; then
        source "$HOME/.cargo/env"
    fi
fi

# Initialize the project with UV
echo "Setting up AI Efficiency Courses with UV..."
uv python install 3.10
uv sync

echo "Setup complete! Activate the environment with:"
echo "source .venv/bin/activate"

# # Setup Hugging Face cache directory (optional)
# CACHE_PATH=<path_to_cache>
# export TORCH_HOME=$CACHE_PATH
# export HF_HOME=$CACHE_PATH
# export HUGGINGFACE_HUB_CACHE=$CACHE_PATH
# export HUGGINGFACE_ASSETS_CACHE=$CACHE_PATH
# export TRANSFORMERS_CACHE=$CACHE_PATH
# mkdir -p $HF_HOME
# export HF_TOKEN=<hf_token>

# # Export Pruna token (optional)
# export PRUNA_TOKEN=<pruna_token>
