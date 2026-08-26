# fuckinphilosophers

Fuckin' Philosophers — a philosophy-papers site. Astro, fully static, served
by a Cloudflare Worker, following the house pattern from
[gignsky/council](https://github.com/gignsky/council) via
[gignsky/kottonmouth](https://github.com/gignsky/kottonmouth).

## What lives where

- `papers/*.tex` — the LaTeX source of record for each paper. Kept out of
  `public/` on purpose: the comments carry the assignment prompt and other
  notes that don't belong on the published site.
- `public/papers/*.pdf` — the typeset PDFs (XeLaTeX output), served
  as-is for download.
- `src/pages/papers/*.astro` — the HTML rendering of each paper, transcribed
  from the LaTeX so the essay is readable (and indexable) without opening
  the PDF.

## Develop

```sh
nix develop    # or bring your own Node 22
npm install
npm run dev    # localhost:4321
```

## Deploy (Cloudflare Git integration — the council pattern, no GitHub secrets)

One-time setup, in order:

1. TODO(domain): buy the domain through Cloudflare Registrar (the zone must
   be active in the same account before the first deploy), then uncomment
   the `routes` block in `wrangler.jsonc`. Until then the worker serves on
   `*.workers.dev` only.
2. Workers & Pages → Create → import this repo. Configure the build:
   - Root directory: *(blank)*
   - Build command: `bash scripts/cloudflare-build.sh`
   - Deploy command: `npx wrangler deploy`
3. Push to `main` → Cloudflare builds `dist/` and deploys the worker.

## CI on pull requests into main (the council pattern)

- **Screenshot pages** (`.github/workflows/screenshot.yml`) builds the site,
  screenshots every page with Playwright (`scripts/screenshot/`), and posts
  them as a single auto-updating PR comment, with pages whose rendered HTML
  differs from `main` (new pages included) listed first, pre-expanded.
  Images live on a custom `refs/screenshots/pr-N` ref (cleaned up when the
  PR closes) so Cloudflare's Git integration never sees a push for them.
  While this repo is private the comment links to each screenshot instead of
  inlining it, and switches to inline images automatically if the repo goes
  public (or if the `SCREENSHOTS_REPO` variable + `SCREENSHOTS_TOKEN` secret
  point at a public assets repo — see the workflow).
- **Cloudflare build script check**
  (`.github/workflows/cloudflare-build-debug.yml`) runs
  `scripts/cloudflare-build.sh` exactly as the Cloudflare dashboard does and
  verifies `wrangler.jsonc`, `worker/index.js`, and `dist/` come out in
  place — so a broken build never reaches the deploy.

## Adding a paper

1. Drop the LaTeX source in `papers/` and the compiled PDF in
   `public/papers/` (matching basenames).
2. Transcribe the essay into a new page under `src/pages/papers/` (the
   moral-relativism page is the template — byline block, body, downloads
   box).
3. Add the paper to the list in `src/pages/index.astro`.
