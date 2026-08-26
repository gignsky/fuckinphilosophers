// Hostname canonicalization in front of the static assets, lifted from
// gignsky/kottonmouth. Anything that is not the canonical host gets a 301 to
// the same path on the canonical, so search engines and link previews only
// ever see one URL per page.
//
// Preview deploys (*.workers.dev) and local `wrangler dev` are passed through
// untouched — redirecting those would make previews unusable. Until the
// custom-domain routes in wrangler.jsonc are live, everything arrives on
// *.workers.dev and this worker is a pure passthrough.

const CANONICAL = 'fuckinphilosophers.com';

const PASSTHROUGH = (hostname) =>
  hostname === CANONICAL ||
  hostname.endsWith('.workers.dev') ||
  hostname === 'localhost' ||
  hostname === '127.0.0.1';

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (!PASSTHROUGH(url.hostname)) {
      url.hostname = CANONICAL;
      url.protocol = 'https:';
      url.port = '';
      return Response.redirect(url.toString(), 301);
    }
    return env.ASSETS.fetch(request);
  },
};
