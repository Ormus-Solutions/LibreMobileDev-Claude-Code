# App Store Optimization

App Store and Google Play listing optimization: metadata, keywords, screenshots, store A/B tests, ratings and reviews, rank monitoring.

## What's Included

### Agents
- **aso-specialist** - Writes or audits an App Store or Google Play listing (title, subtitle, keyword field, description, screenshots, ratings and reviews strategy), researches keywords, plans store A/B tests

### Commands
- `/aso` - Audit or optimize a listing: `audit`, `keywords`, `screenshots`, `monitor`

### Skills
- **aso-patterns** - iOS keyword field rules, a title and subtitle framework, Google Play description structure, store A/B testing, review prompts, a seasonal calendar, screenshot sizes

## Install

```
/plugin install app-store-optimization --marketplace Ormus-Solutions/LibreMobileDev-Claude-Code
```

From a terminal: `claude plugin install app-store-optimization --marketplace Ormus-Solutions/LibreMobileDev-Claude-Code`. This one-step form needs Claude Code 2.1.275 or later; on an older version add the marketplace first, as the [root README](../../README.md#quick-start) shows.

## Quick Start

```bash
# Full listing audit for iOS
/aso audit --ios

# Android keyword optimization for Spanish market
/aso keywords --android --locale es-ES

# Screenshot brief for both stores
/aso screenshots --both

# Set up monitoring after a metadata update
/aso monitor --both
```

## Metadata Limits

| Store | Field | Limit | Notes |
| -- | -- | -- | -- |
| iOS | Title | 30 characters | Highest keyword weight |
| iOS | Subtitle | 30 characters | Secondary keyword weight |
| iOS | Keyword field | 100 characters | Comma-separated, no spaces around commas, no words from title or subtitle |
| iOS | Promotional text | 170 characters | Not search-indexed, updatable without app update |
| iOS | Description | 4000 characters | Not App Store-indexed |
| Google Play | Title | 30 characters | Highest ranking weight |
| Google Play | Short description | 80 characters | Second highest weight, appears in search results |
| Google Play | Long description | 4000 characters | Fully indexed, keyword density matters |

## Store A/B Tests

| Test | Can test | Traffic | Run until |
| -- | -- | -- | -- |
| iOS Product Page Optimization | App icon, screenshots, preview video, promotional text | Apple auto-splits across up to 3 treatment variants | Minimum 1 week; 2-4 weeks recommended for low-traffic apps |
| Google Play Experiments | Icon, feature graphic, screenshots, short/long description | 10-50% to variant, remaining to original | 500+ conversions per variant |

## Critical Rules

- Never repeat words already in the title or subtitle in the iOS keyword field
- No competitor brand names in the keyword field - Apple rejects listings for this
- Never use irrelevant keywords - App Store penalizes with ranking demotion
- Title keywords carry 3-5x weight vs keyword field - place the highest-volume term there
- First screenshot must communicate core value in 3 seconds
- Measure changes against a 14-day baseline before drawing conclusions
- Localize independently per market - do not translate, research keywords natively
- Never incentivize reviews - both stores prohibit it and will penalize
- Do not request a review on first app launch - Apple shows the iOS prompt at most 3 times per 365 days
