# Kalyan AI Video Generator

A free-first workspace for creating short AI videos with the official, open-source **Agnes Video Generator** engine.

## Mac — easiest setup

1. Download this repository as a ZIP from GitHub and extract it.
2. Open the extracted folder.
3. Double-click **Start-on-Mac.command**.
4. If macOS blocks it, right-click the file, choose **Open**, then confirm.
5. On the first run, the launcher checks Apple Command Line Tools and installs Homebrew, Node.js and Python if missing. macOS may ask for your Mac login password.
6. The Agnes launcher downloads its required packages automatically. Keep the Terminal window open.
7. Open http://localhost:8765 when the server is ready.
8. Add your free Agnes API key inside Agnes settings.

No manual Node.js, Python or FFmpeg download is needed. An internet connection is required for first-time setup. The Mac launcher uses official Homebrew and Apple tools; Homebrew installation may require administrator approval.

## Where your generated videos are saved

When you start Agnes using **Start-on-Mac.command** or `bash scripts/start.sh`, this project stores Agnes data inside the extracted project folder:

- **Generated files:** `Generated-Videos/.agnes-home/workspace/`
- Each video task has its own folder.
- The final rendered video is named **`final_video.mp4`** inside that task folder.
- You can also use the **Download** button in the Agnes web interface to save the MP4 through your browser.

In Finder, open the extracted `kalyan-ai-video-generator` folder → `Generated-Videos` → `.agnes-home` → `workspace`. Press **Command + Shift + .** in Finder if hidden folders are not visible.

Keep the extracted project folder in a location with enough free disk space. Do not delete `Generated-Videos` if you want to keep your generated videos and task history.

## Other ways to use it

### Option 1 — Online creator (no local setup)

Open the official Agnes web creator: https://video.lichuanyang.top/en/studio

- No local installation or GPU required.
- Create a free Agnes AI API key at https://platform.agnes-ai.com if the creator asks for one.
- Keep the key private; never add it to GitHub or share it in screenshots.
- Online Studio downloads are handled by your browser; check your Mac **Downloads** folder.

### Option 2 — Manual local start

Requirements: Node.js 18+, Python 3.10+ and an internet connection.

Run `npm start` or `bash scripts/start.sh` from the repository folder, then open http://localhost:8765.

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
