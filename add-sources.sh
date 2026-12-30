#!/usr/bin/env bash
# Adds the upstream source repos as shallow submodules under vendor/.
# Run from a git clone of your own repo. Safe to run again.
set -euo pipefail
cd "$(dirname "$0")"
git rev-parse --is-inside-work-tree >/dev/null

for repo in \
  greensock/GSAP motiondivision/motion diffusionstudio/lottie \
  mrdoob/three.js pmndrs/react-three-fiber \
  heygen-com/hyperframes remotion-dev/remotion motion-canvas/motion-canvas 3b1b/manim \
  browser-use/video-use FFmpeg/FFmpeg WyattBlue/auto-editor mifi/lossless-cut \
  openai/whisper m-bain/whisperX danielgatis/rembg
do
  dir="vendor/${repo##*/}"
  [ -e "$dir/.git" ] && continue
  GIT_LFS_SKIP_SMUDGE=1 git submodule add --depth 1 "https://github.com/$repo.git" "$dir"
  git config -f .gitmodules "submodule.$dir.shallow" true
done
git add .gitmodules
echo "Done. Now run: git commit -m 'Add upstream sources' && git push"
