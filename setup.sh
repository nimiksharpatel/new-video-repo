#!/usr/bin/env bash
# One-time setup. Needs: Node 22.19+, git, uv (https://docs.astral.sh/uv/).
set -euo pipefail
cd "$(dirname "$0")"

for c in node npm git uv; do
  command -v "$c" >/dev/null || { echo "Missing: $c - install it first."; exit 1; }
done

SUDO=""
if [ "$(id -u)" -ne 0 ] && command -v sudo >/dev/null; then SUDO="sudo"; fi
if command -v apt-get >/dev/null; then
  $SUDO apt-get update
  $SUDO apt-get install -y ffmpeg build-essential pkg-config libcairo2-dev libpango1.0-dev
elif command -v brew >/dev/null; then
  brew install ffmpeg cairo pango pkg-config
else
  echo "Install FFmpeg, Cairo and Pango yourself (see README)."
fi

npm install
(cd motion-canvas && npm install)

# Separate environments: WhisperX and rembg have conflicting dependencies.
for name in main whisperx rembg; do
  uv venv --allow-existing --python 3.12 ".venvs/$name"
  uv pip install --python ".venvs/$name" -r "requirements/$name.txt"
done

# Claude Code skills
npx -y skills add heygen-com/hyperframes --skill '*' --agent claude-code -y
npx -y skills add diffusionstudio/lottie --skill text-to-lottie --agent claude-code -y

VU="$HOME/Developer/video-use"
[ -d "$VU" ] || git clone https://github.com/browser-use/video-use "$VU"
(cd "$VU" && uv sync)
mkdir -p "$HOME/.claude/skills"
ln -sfn "$VU" "$HOME/.claude/skills/video-use"

echo "Done. See README.md for the ElevenLabs key and LosslessCut."
