# Search adapter (optional)
Uses the official Google Custom Search JSON API for accounts with existing access. Requires GOOGLE_SEARCH_API_KEY and GOOGLE_SEARCH_ENGINE_ID environment variables. Availability and quota depend on account eligibility; no automatic fallback to scraping.

Run: node adapters/search/cli.mjs kokoio

Outputs JSON URLs, titles and snippets. Feed selected URLs into the existing crawl pipeline. Keep credentials out of source and logs. CAPTCHA assets are not loaded by Core. Passive challenge reporting remains separate; a challenge is not a successful search result.

Tests: node --test adapters/search/google-api.test.mjs bench/common/challenge.test.mjs
