# video-studio

Animation, 3D, video, editing, caption and background-removal tools, set up for Claude Code.

## Setup
Linux, macOS, WSL or GitHub Codespaces. Needs Node 22.19+, git and [uv](https://docs.astral.sh/uv/).

    bash setup.sh

On Windows, use WSL or Codespaces.

## After setup
- **video-use** transcribes with ElevenLabs Scribe (not Whisper) and needs an API key.
  Put `ELEVENLABS_API_KEY=...` in `~/Developer/video-use/.env`. Transcription uses credits.
- **LosslessCut** is a desktop app: download from https://github.com/mifi/lossless-cut/releases
- **Motion Canvas**: `motion-canvas/` has the packages only. To start a full project with sample
  scenes, run `npm init @motion-canvas@latest`.
- **Remotion**: check its license terms before company use: https://www.remotion.dev/license

## Use with Claude Code
Run `claude` in this folder. It reads `CLAUDE.md`.

## Upstream source code
`bash add-sources.sh` links each tool's repo under `vendor/` as a submodule, for reference.
Installs still come from npm and PyPI. `vendor/manim` is 3b1b's ManimGL; `requirements/main.txt`
installs Manim Community, a different package with a different API.
