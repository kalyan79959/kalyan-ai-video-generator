# Kalyan AI Video Generator

Browser-only AI video generation for Kalyan's stories and SameBrain promotional videos. **No Mac software installation is required.** Generation runs on a GitHub-hosted Linux runner using the open-source Agnes Video Generator.

## Generate a complete story video

1. Create or sign in to your Agnes account: https://platform.agnes-ai.com
2. Create an API key.
3. In this repository open **Settings → Secrets and variables → Actions → New repository secret**.
4. Set the name to exactly `AGNES_API_KEY`, paste your key as the value, and save. Never paste the key into chat, a prompt, or a committed file.
5. Open the **Actions** tab: https://github.com/kalyan79959/kalyan-ai-video-generator/actions
6. Select **Generate Full Story Video** → **Run workflow**.
7. Paste the complete story into **story_text**. The manuscript workflow splits the story into paragraphs/scenes, creates scene prompts and clips, adds subtitles, stitches the clips, and returns one final MP4.
8. Keep the visual style default or edit it, then click **Run workflow**.
9. When the run succeeds, open it and download the **kalyan-full-story-video** artifact. Extract the ZIP to get `final_story_video.mp4`.

You can do all of this in a browser on your Mac or phone. Do not run the old local Mac launcher and do not install Node.js, Python, or Homebrew for this cloud workflow.

## Current audio limitation

This cloud workflow deliberately disables Agnes narration audio because the upstream engine's published 22-language voice catalog does not list Telugu. This avoids accidentally generating Chinese narration. Subtitles remain enabled, but **Telugu spoken dialogue / lip-sync and background music are not included yet**. We should add a verified Telugu audio track workflow only after confirming a suitable supported TTS or audio source; do not assume it is already available.

## Cost and availability

- GitHub-hosted runner usage for a public repository is subject to GitHub's current Actions terms and limits.
- Video generation is provided by Agnes and depends on its API access, model availability, and shared queue. Free generation is not guaranteed to be unlimited or instant.
- A full story can take substantially longer than a short clip. The workflow can wait up to 6 hours, but that does not guarantee the provider will finish.
- If Agnes returns HTTP 503 `video_queue_full`, no final MP4 artifact is created. Try again later when the shared queue is less busy.
- GitHub artifacts are temporary and retained for 30 days. Download the MP4 before it expires.
- Do not enable paid models or providers if you want to avoid charges.

## Prompt packs

- `prompts/kalyan-dark-files.md` — Kalyan horror-series scene prompts.
- `prompts/samebrain-promo.md` — SameBrain promotional video prompts.

For the Kalyan – DARK FILES / ROOM 309 series, use the supplied Kalyan reference photo when the generation workflow supports character-reference uploads. The current manuscript workflow does not upload a reference photo, so exact face consistency is not guaranteed.

## Upstream engine

- Source: https://github.com/lcy362/agnes-video-generator
- API documentation: https://github.com/lcy362/agnes-video-generator/blob/master/docs/public/api.md
- Agnes API key: https://platform.agnes-ai.com

## Project separation

This repository is independent. It does not modify SameBrain User App, SameBrain Admin App, Firebase, Play Store, or their repositories.
