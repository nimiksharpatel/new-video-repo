# Video studio

## Which tool for what
- Web animation: GSAP, Motion (`motion`), Lottie (`lottie-web` to play, `text-to-lottie` skill to generate)
- 3D: Three.js, React Three Fiber
- Video from code: HyperFrames (HTML), Remotion (React), Motion Canvas (`motion-canvas/`), Manim (math)
- Editing: video-use skill, FFmpeg, auto-editor (silence cuts). LosslessCut is a desktop app the user runs.
- Captions: WhisperX for word-level timing, Whisper for plain transcripts
- Background removal: rembg

## Commands
- `.venvs/main/bin/manim -pql scene.py SceneName`
- `.venvs/main/bin/auto-editor media/input/in.mp4 -o media/output/out.mp4`
- `.venvs/main/bin/whisper in.mp4 --model small --output_format srt --output_dir media/output`
- `.venvs/whisperx/bin/whisperx in.mp4 --model small --compute_type int8 --device cpu --output_dir media/output`
- `.venvs/rembg/bin/rembg i in.png out.png`
- `npx hyperframes init my-video`

## Rules
- Put source footage in `media/input/`, renders in `media/output/`. Never overwrite source files.
- Never commit `.env`, API keys or media.
