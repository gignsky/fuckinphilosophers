// @ts-check
import { defineConfig } from 'astro/config';

export default defineConfig({
  // TODO(domain): confirm/purchase the canonical domain through Cloudflare
  // Registrar, then wire up the custom-domain routes in wrangler.jsonc.
  // `site` only feeds canonical/OG tags, so previews can keep it as-is.
  site: 'https://fuckinphilosophers.com',
  output: 'static',
});
