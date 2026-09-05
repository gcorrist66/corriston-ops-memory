# Content Miner

## Purpose
- Advisory WordPress plugin: inventories the content library from the database and recommends Keep, Refresh, Consolidate, Differentiate, Create, or Localize.
- Never deletes, redirects, rewrites, or publishes. Human decides; the tool only advises.
- Paired with Content Miner Relay (serverless broker) for one-click Google auth (Search Console + GA4, read-only) and bundled embeddings. Relay calls require an active Freemius license bound to the exact WordPress origin.

## Current status
- v1.1.1. Free/Pro editions via Freemius.
- Reads Yoast, Rank Math, AIOSEO. Imports 28-day GA4 landing-page evidence.
- Scores SEO, AEO, GEO, AIO as four separate evidence tracks.

## Last notable work
- 2026-07-24 — Leap (leaptodigital.com) intro call. Bri Bennett assigned to evaluate Content Miner as a formal action item (per Gemini meeting notes). Leap runs WordPress + Yoast, ~323 ranked pages, stale 2020–22 content, 16 posts in /uncategorized/. Strong pilot candidate.

## Open items
- **Tester onboarding for Bri Bennett (Leap).** Blocked on which origin she installs against — Leap plans to "apply updates on non-core sites initially," so the Freemius license origin is probably NOT leaptodigital.com. Confirm domain before issuing.
- **Security/data-handling one-pager.** A plugin install on a PE-backed company's production WordPress will get a security review. Data boundaries are strong (read-only scopes, 60s token TTL in Upstash, no report data through relay, page text never stored) but not packaged for someone else's IT team.
- **Comparison page** — "Content Miner and your SEO platform" for corristonconsulting.com/products/content-miner. Framing: different job, not better tool. Keep SEMrush/Ahrefs; they answer "how are we performing," Content Miner answers "what do we actually have." Table organized by job-to-be-done. Include a "when you don't need this" section for credibility. Proof point: a real site (anonymized) whose best-performing content appears in no XML sitemap.

## Next actions
- **V2 — Page Suggestions / gap analysis. Build when the plate clears.**
  - Differentiator vs SEMrush/Ahrefs Keyword Gap: theirs is competitor-driven ("competitors rank for X, you don't") and every customer gets the same list. Ours is **evidence-driven**, using two things crawlers can't reach:
    1. **Search Console impressions the site already earns but has no page targeting.** Demand Google is already showing them, unclaimed. The relay already pulls GSC, so the data path exists.
    2. **The actual library**, so it can distinguish "you're missing this" from "you have this but it's buried in a 2021 post nobody links to." Outside-in tools call both a gap; only one is.
  - Reframe: not "find keywords" but **"what does the site already almost rank for, and do we own a page for it?"**
  - Keep V2 off the public comparison table or clearly mark as roadmap — page credibility depends on shipped-vs-planned being unambiguous. Same when showing Bri.

## Sales intel
- **Leap uses SEMrush.** "We already have SEMrush" is the objection that decides the deal. Bri needs a one-sentence answer she can repeat to Natalie: crawlers see what's public and reachable; Content Miner sees what you own — drafts, scheduled posts, unlinked pages, non-public custom post types, and pre-commission "have we already written this?" validation.
- Content Miner's price point looks small next to an existing SEMrush line item — likely buyable without a heavy approval cycle.
- **Bri lit up at the meta-prompt / prompt-tooling idea** for her own AI use. Cheap to deliver, strong champion-maker. Candidate add-on: a content-team prompt library built on Leap's brand voice and product language. Worth folding into a retainer.
