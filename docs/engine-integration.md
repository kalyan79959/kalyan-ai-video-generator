# Agnes engine integration

This repository launches the upstream Agnes engine through its published npm package; it does not vendor, fork, or patch upstream source.

## Local requirements

- Node.js 18+
- Python 3.10+
- Internet access for first-run installation

## Start on macOS / Linux

From the repository root:

```bash
bash scripts/start.sh
```

Or:

```bash
npm start
```

The launcher executes:

```bash
npx --yes free-short-video --no-open
```

The upstream npm launcher creates its own virtual environment and data directory (normally `~/.agnes-video`) and starts the local service on port 8765. Keep the terminal running while generating videos.

## Start on Windows

Install Node.js 18+ and Python 3.10+, open PowerShell in the repository folder, then run:

```powershell
npm start
```

## Configure the free API key

1. Create a key at https://platform.agnes-ai.com.
2. Open the local Agnes page at http://localhost:8765.
3. Enter the key in the Agnes Web UI's API key/settings panel.

Alternatively, set `AGNES_API_KEY` in your terminal before starting the app. Do not commit real keys to GitHub. This repository intentionally does not store credentials.

## Online option

If you do not want to install Node/Python, use https://video.lichuanyang.top/en/studio directly.

## Upstream source and maintenance

- Upstream repository: https://github.com/lcy362/agnes-video-generator
- npm package: https://www.npmjs.com/package/free-short-video
- Setup guide: https://github.com/lcy362/agnes-video-generator/blob/master/docs/public/getting-started.md

The npm package tracks upstream releases. For exact options, model availability, API configuration and troubleshooting, consult the upstream README and getting-started guide. This wrapper does not guarantee that provider queues are available at all times.
