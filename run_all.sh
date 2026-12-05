#!/bin/zsh
# Runs the notebook top to bottom (saving outputs in place) and exports HTML.
# Secrets come from the environment, from a local .env file (git-ignored), or from `gh auth token`; none is ever printed.
set -euo pipefail
cd "$(dirname "$0")"

if [[ -f .env ]]; then set -a; source .env; set +a; fi
if [[ -z "${GITHUB_TOKEN:-}" ]] && gh auth status >/dev/null 2>&1; then export GITHUB_TOKEN="$(gh auth token)"; fi
if [[ -z "${GITHUB_REPO:-}" ]] && gh auth status >/dev/null 2>&1; then export GITHUB_REPO="$(gh api user -q .login)/vae-agent-assignment"; fi
: "${GEMINI_API_KEY:?GEMINI_API_KEY is not set (put it in .env or export it)}"
: "${GITHUB_TOKEN:?GITHUB_TOKEN is not set (export it, or run gh auth login)}"
: "${GITHUB_REPO:?GITHUB_REPO is not set (owner/name)}"

# python.org builds of Python on macOS ship without root certificates; certifi's bundle fixes the MNIST download.
export SSL_CERT_FILE="$(.venv/bin/python -c 'import certifi; print(certifi.where())')"

.venv/bin/jupyter nbconvert --to notebook --execute --inplace \
  --ExecutePreprocessor.timeout=3600 Assignment3_VAE_Agent.ipynb
.venv/bin/jupyter nbconvert --to html Assignment3_VAE_Agent.ipynb
echo "done: Assignment3_VAE_Agent.ipynb (with outputs) and Assignment3_VAE_Agent.html"
