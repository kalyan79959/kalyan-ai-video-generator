# Kalyan AI Video Generator

A free-first workspace for planning and producing short AI videos using the open-source **Agnes Video Generator** workflow.

> This repository is a starter workspace and prompt pack. It does not copy or redistribute the upstream Agnes application. Use the official Agnes web app or follow its upstream self-hosting instructions.

## What this workspace is for

- Text-to-video and image-to-video planning
- Short-form story scenes and dialogue
- Telugu/Tenglish/Hindi/English narration drafts
- Prompt packs for **Kalyan – DARK FILES / ROOM 309**
- Promotional video prompt packs for **SameBrain**

## Free-first workflow

1. Open the Agnes Video Generator project: https://github.com/lcy362/agnes-video-generator
2. Read its latest README and choose its official web edition or self-hosting route.
3. The upstream README describes free Agnes AI models and requires an Agnes AI API key. Create/manage that key at https://platform.agnes-ai.com.
4. Never paste your API key into a prompt, GitHub file, screenshot, or public issue. Keep it in a local environment variable or the official app's secure key field.
5. Start with a short test clip before creating a full sequence. Shared free queues may be busy.

## Upstream notes

- Upstream project: https://github.com/lcy362/agnes-video-generator
- License stated by upstream: MIT
- Upstream web edition: https://video.lichuanyang.top
- The upstream README documents short clips, multi-shot story workflows, narration and subtitles. Model availability and limits can change; check the upstream README before each session.
- The upstream README warns about a 9:16 rotation issue on some 2.5-series models. Test the chosen model and aspect ratio before producing a batch.

## Repository layout

- `prompts/kalyan-dark-files.md` — horror-series prompt template
- `prompts/samebrain-promo.md` — SameBrain promotional video template
- `.env.example` — safe placeholder configuration; contains no real secrets

## Important

This repo is separate from all SameBrain application repositories. It does not change Firebase, Android source code, Play Store releases, or admin systems.
