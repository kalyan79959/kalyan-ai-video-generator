# Kalyan AI Video Generator

A free-first workspace for creating short AI videos with the official, open-source **Agnes Video Generator** engine.

## Start creating

### Option 1 — No installation (fastest)

Open the official Agnes web creator: https://video.lichuanyang.top/en/studio

- No local installation or GPU required.
- Create a free Agnes AI API key at https://platform.agnes-ai.com if the creator asks for one.
- Keep the key private; never add it to GitHub or share it in screenshots.

### Option 2 — Run the engine from this repository

Requirements:
- Node.js 18+
- Python 3.10+
- Internet connection for the first-time package/dependency setup

1. Download or clone this repository.
2. Open a terminal in the repository folder.
3. Run `npm start` (or `bash scripts/start.sh`).
4. Open the local address shown by Agnes, normally http://localhost:8765.
5. Add your free Agnes AI API key in the Agnes Web UI's API key/settings panel.

The launcher runs the official `free-short-video` npm package. It does not copy or modify the upstream engine source, so upstream fixes and releases remain independent.

## Project prompt packs

- `prompts/kalyan-dark-files.md` — Kalyan horror-series scene prompts
- `prompts/samebrain-promo.md` — SameBrain promotional video prompts

Use the supplied reference photo for Kalyan when the video workflow supports image references. Keep his identity consistent; do not rename him Arjun.

## Upstream engine

- Source: https://github.com/lcy362/agnes-video-generator
- Official online creator: https://video.lichuanyang.top/en/studio
- Free API key: https://platform.agnes-ai.com
- License: MIT (as stated by upstream)

The upstream project documents text-to-video, image-to-video, multi-shot stories, narration and subtitles. Model limits and availability can change; check the upstream README.

## Free usage notes

- The app itself is open source and free.
- Video generation requires an Agnes AI API key and depends on the provider's current free-model availability and queue capacity.
- Free shared queues may be busy; generation is not guaranteed to be instant.
- Do not choose optional paid third-party providers if you want to stay on the free workflow.

## Safety and secrets

Never commit real API keys, tokens, passwords, or personal credentials. Configure the key in the local Agnes UI or pass it as a local environment variable. The repository's `.gitignore` excludes `.env` files.

## Repository separation

This project is independent. It does not modify SameBrain User App, SameBrain Admin App, Firebase, Play Store, or their repositories.
