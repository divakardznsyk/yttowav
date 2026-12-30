# yttowav

Paste a YouTube video or playlist link, get WAV files (`Artist - Title.wav`) plus cover art (`.jpg`). Runs in any browser.

Setup, once:
1. GitHub repo Settings > Pages > Deploy from a branch > `main` / root.
2. Sign up at apify.com and copy your API token (Settings > API & Integrations).
3. Open https://divakardznsyk.github.io/yttowav/ and paste the token.

The downloading is done by a third-party Apify actor, `khadinakbar/youtube-to-mp3-downloader`, which charges your Apify credit per track.
The token is stored in your browser, so don't use it on a shared device.
