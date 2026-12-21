# Cloud video generation

The supported workflow for this project is browser-only GitHub Actions. No software needs to be installed on the user's Mac.

## Full-story workflow

The `.github/workflows/generate-video.yml` workflow submits the full story to Agnes' documented `POST /api/tasks/manuscript` endpoint. This is the upstream long-form pipeline: it splits the manuscript into paragraphs, generates scene prompts and clips, and concatenates the finished scenes into one video.

Inputs:
- `story_text`: complete manuscript (Agnes documents a 50,000-character maximum).
- `visual_style`: visual direction applied to the manuscript task.

The workflow uses a vertical 720×1280 frame and 10-second target scene duration, waits for the manuscript task to complete, then downloads `/api/video/{task_id}` as a single MP4 artifact.

## Audio and language note

The upstream published TTS catalog documents 22 language groups but does not include Telugu. The workflow therefore sets `audio_enabled=false` to avoid silently using the default Chinese voice. Subtitles are enabled. Telugu narration, dialogue audio, lip-sync, and music require a separately verified audio workflow and are not claimed by this version.

## Run from GitHub

1. Add `AGNES_API_KEY` under repository Actions secrets.
2. Open Actions → Generate Full Story Video → Run workflow.
3. Paste the full story and optionally adjust visual style.
4. Download `kalyan-full-story-video` after a successful run.

The older local launcher is optional documentation only; it is not required or used by this cloud workflow.

## Upstream references

- https://github.com/lcy362/agnes-video-generator
- https://github.com/lcy362/agnes-video-generator/blob/master/docs/public/api.md
