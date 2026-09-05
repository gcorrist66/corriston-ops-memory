# SEO / GEO / AEO Checker

## Purpose
- Free public tool at corristonconsulting.com/products/seo-geo-aeo-checker, backed by `/api/seo-check` in the corriston-consulting repo.
- Scores any public URL on three pillars — SEO (Google rankings), GEO (AI citation), AEO (answer snippets) — plus signal detection for llms.txt, OKF, AI-crawler access in robots.txt, sitemap presence, and content freshness.
- Doubles as top-of-funnel lead gen. Layne Padilla (Leap) ran it before booking the intro call that became a retainer conversation.

## Current status
- Live. Pure heuristics, no LLM calls — cost per scan is ~6 cheap HTTP fetches, effectively zero.
- **2026-07-24:** scan logging + per-IP rate limiting shipped (`68b664e`). Every scan writes to `checker_scans` (URL, domain, per-pillar scores, status, IP, user agent, referrer). Limits: 15/hour, 40/day per IP, fail-open. `/privacy` discloses IP logging with 12-month retention.
- **2026-07-24:** admin dashboard shipped (`767af58`) at /admin/checker — domain activity rollup, HOT badge at 3+ scans, recent-scan table, click-a-domain filtering. Lead-intel play: when a lead arrives, look up their domain and see which pages they tested.
- Both commits landed on branch `codex/content-miner-v1-page` — **confirm they reach `main`** or a future main-based deploy reverts them.

## Last notable work
- 2026-07-24 — dogfooded the checker on our own new article (`content-inventory-vs-seo-platforms`). Codex scored it locally pre-deploy via the `shouldUseLocalCanonicalFetch` branch (POST to localhost API with a www.corristonconsulting.com target scores the local render). 73 → 88 overall after edits. That pre-publish workflow should be standard for every new article.

## Open items
- **AEO score has a structural ceiling for essay-format content.** FAQPage schema is worth 25 points and HowTo 15 — 40 points that are unavailable to a normal article with no visible FAQ and no step-based instructions. Our own article scored SEO 100 / GEO 100 / AEO 65, and the only remaining "failures" were the checker asking for markup it would be wrong to add (Google penalizes FAQPage schema without a visible FAQ).
  - Risk: a client writes a perfectly good essay, sees 65, and concludes they failed. Bri Bennett (Leap) running their blog posts through it will hit this immediately.
  - Precedent already in the code: `isEntityHomePage && aeoScore < 60 → aeoScore = 60`, with an explanatory note. Brand homepages already get this treatment.
  - Fix options: (a) similar floor for article-format content, (b) a note when FAQ/HowTo are legitimately inapplicable — e.g. "Essay-format content without a visible FAQ or step-based instructions caps around 65 on AEO. Expected, not a failure," or (c) show AEO as a percentage of *applicable* points rather than a flat 100 scale.
- **Citation counter is narrow.** Only counts `.gov/.edu/.org` links, `<cite>` tags, and `[1]`-style refs. A legitimately sourced link to vendor documentation (e.g. semrush.com) scores zero, which nudges toward citation padding. Consider counting any outbound link to a distinct external domain, weighted lower than authoritative TLDs.

## Next actions
- Decide and ship the AEO essay-format handling before Content Miner testers start scoring their own content.
- Merge `codex/content-miner-v1-page` to `main`.
- **Morning digest** — scheduled task emailing new domains scanned yesterday + hot domains that haven't converted. Blocked on an authenticated endpoint (e.g. `/api/admin/checker-digest?key=…`) since a scheduled task can't reach production Supabase directly; repo `.env.local` points at staging (`uybhmkkpkknlllwcjdks`), production is `ginwzehjjqmvdciwwyvj`.
