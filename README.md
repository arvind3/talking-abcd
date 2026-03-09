# SIPs - Self-Describing ABCD

SIPs is a mobile-first alphabet website for toddlers ages 2 to 5. Each letter card introduces a friendly object, shows a colorful illustration, and speaks a short first-person story using the browser's built-in speech synthesis.

The project is fully static and works on GitHub Pages with no backend, no server code, no database, and no paid APIs.

## What it includes

- 26 responsive alphabet cards from A to Z
- Toddler-friendly stories stored in [`data/letters.json`](./data/letters.json)
- Matching SVG illustrations in [`assets/images/`](./assets/images/)
- Browser narration powered by `window.speechSynthesis`
- One active speaker at a time
- Replay and stop controls
- A random `Surprise Me` button
- Local progress tracking with `localStorage`
- Sparkle celebration when a story finishes

## Tech stack

- HTML
- CSS
- JavaScript
- Web Speech API speech synthesis

## How speech works

The site uses the browser Web Speech API:

- `window.speechSynthesis`
- `SpeechSynthesisUtterance`

When a child taps a card:

1. Any current narration is stopped.
2. A new utterance is created for that card's story.
3. The app picks a friendly English voice if the browser exposes one.
4. The story plays at a slightly slower rate for young listeners.
5. The active card is highlighted until narration ends.

If the browser does not provide a preferred voice, the app falls back to the default available voice.

## Project structure

```text
index.html
styles.css
script.js
data/
  letters.json
assets/
  images/
scripts/
  generate-assets.ps1
```

`scripts/generate-assets.ps1` is a local helper used to generate the SVG illustrations and the JSON dataset. It is not needed at runtime on GitHub Pages.

## Run locally

Because the site fetches `data/letters.json`, serve it over a local web server instead of opening `index.html` directly from the file system.

### Option 1: Python

```bash
python -m http.server 4173
```

Then open:

```text
http://localhost:4173
```

### Option 2: VS Code Live Server

Open the folder and start Live Server from the editor.

## Deploy to GitHub Pages

1. Create a new GitHub repository.
2. Upload the contents of this project to the repository root.
3. Commit and push the files.
4. In GitHub, open `Settings -> Pages`.
5. Under `Build and deployment`, choose `Deploy from a branch`.
6. Select the `main` branch and the `/ (root)` folder.
7. Save the settings.
8. Wait for the Pages deployment to finish.
9. Visit the live site at:

```text
https://username.github.io/repository-name
```

The app uses relative paths, so it works correctly from a GitHub Pages project URL.

## Regenerate the data or artwork

If you want to regenerate the generated assets locally:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/generate-assets.ps1
```

That command rewrites:

- `data/letters.json`
- every SVG inside `assets/images/`

## Notes for parents and teachers

- No login is required.
- No analytics or ads are included.
- All audio uses the device browser's own speech engine.
- The experience is designed for touch screens first, but also works on desktop browsers.
