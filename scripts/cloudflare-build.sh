#!/usr/bin/env bash
# Build script for Cloudflare's Git integration (Workers Builds), following
# the council pattern (gignsky/council): the dashboard runs this instead of a
# Nix build, because the Cloudflare build image has no Nix.
#
# Expected dashboard configuration:
#   Root directory:  (blank)
#   Build command:   bash scripts/cloudflare-build.sh
#   Deploy command:  npx wrangler deploy
#
# No binary download is needed — the build image ships Node, and Astro is a
# package.json dependency. Astro's static output links relatively, so no
# absolute-URL rewriting is needed for branch previews (`site` only feeds
# canonical/OG tags, which previews can keep).

set -euo pipefail

npm ci
npm run build
