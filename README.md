# Kalyan AI Video Generator

Cloud-first AI video generation for Kalyan's stories and SameBrain promotional videos. **No Mac software installation is required.** Video generation runs on a GitHub-hosted Linux runner using the open-source Agnes Video Generator.

## Generate a video from GitHub

### One-time setup: add your Agnes API key

1. Create or sign in to your free Agnes account: https://platform.agnes-ai.com
2. Create an API key.
3. Open this repository on GitHub.
4. Go to **Settings → Secrets and variables → Actions**.
5. Select **New repository secret**.
6. Name it exactly `AGNES_API_KEY` and paste your key as the value.
7. Save the secret. Never put the key in a file, prompt, commit, or screenshot.

### Run video generation

1. Open the **Actions** tab: https://github.com/kalyan79959/kalyan-ai-video-generator/actions
2. Select **Generate AI Video**.
3. Click **Run workflow**.
4. Enter your video prompt and choose 5, 8, 10, or 12 seconds.
5. Click **Run workflow** and wait for the run to finish.
6. Open the completed run. Under **Artifacts**, download **kalyan-ai-video**.
7. Extract the ZIP. Your video is `final_video.mp4`.

You can run this from a browser on your Mac or phone. Nothing needs to be installed on your Mac.

## Cost and availability

- This repository's workflow is configured for GitHub-hosted Ubuntu runners.
- Standard GitHub-hosted runners are free for public repositories, according to GitHub's Actions documentation.
- Actual video generation is provided by Agnes. It requires an Agnes API key and depends on its model availability, free access conditions, and shared queue. Free generation is not guaranteed to be unlimited or instant.
- GitHub Actions artifacts are temporary downloads (this workflow retains each video artifact for 30 days). Download the video before it expires.
- Do not select optional paid models or providers if you want to avoid charges.

## Prompt packs

- `prompts/kalyan-dark-files.md` — Kalyan horror-series scene prompts.
- `prompts/samebrain-promo.md` — SameBrain promotional video prompts.

Use the supplied reference photo for Kalyan when a workflow supporting image references is added. Keep his identity consistent; do not rename him Arjun.

## Upstream engine

- Source: https://github.com/lcy362/agnes-video-generator
- API and task documentation: https://github.com/lcy362/agnes-video-generator/blob/master/docs/public/api.md
- Agnes API key: https://platform.agnes-ai.com

## Project separation

This repository is independent. It does not modify SameBrain User App, SameBrain Admin App, Firebase, Play Store, or their repositories.
