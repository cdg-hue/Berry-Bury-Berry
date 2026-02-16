# Berry Bury Berry 🫐

> Community-built tool site for the Steam game **Berry Bury Berry**

[![MIT License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Next.js](https://img.shields.io/badge/Next.js-16-black)](https://nextjs.org)
[![Deploy](https://img.shields.io/badge/deploy-berryburyberry.net-purple)](https://berryburyberry.net)

## What is this?

A bilingual (English / 中文) tool site that helps BBB players optimize their gameplay with calculators, checklists, and wiki guides.

**Live site → [berryburyberry.net](https://berryburyberry.net)**

## Features

### Calculators
- **Upgrade Calculator** — Find the cheapest upgrade path for your berries
- **Berry Optimizer** — Maximize berry income per second
- **Rewind Planner** — Plan rewind timing for optimal progression

### Wiki & Guides
- Radio Puzzle solution & walkthrough
- Computer Password guide
- Black Stars checklist (progress saved locally)
- All Endings index + interactive Endings Planner
- Smoothie & Push Pin item guides
- Computer System overview
- And more...

### Other
- Dark / light theme
- Bilingual: English + 中文
- Mobile-responsive
- SEO-optimized with structured data

## Quick Start

```bash
# Prerequisites: Node.js 22+, pnpm
pnpm install
pnpm dev
```

Open [http://localhost:3000](http://localhost:3000).

### Environment Variables

Copy `.env.example` to `.env.local` and fill in values:

```bash
cp .env.example .env.local
```

Required:
- `NEXT_PUBLIC_APP_URL` — Your deployment URL
- `NEXT_PUBLIC_APP_NAME` — Site name
- `NEXT_PUBLIC_DEFAULT_LOCALE` — `en` or `zh`

See `.env.example` for the full list.

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Next.js 16 (App Router + Turbopack) |
| UI | React 19, Tailwind CSS 4, Radix UI |
| Language | TypeScript 5 (strict) |
| i18n | next-intl |
| Charts | Recharts |
| Animation | Framer Motion |
| Deploy | Cloudflare Pages / Vercel / Docker |

## Project Structure

```
src/
├── app/[locale]/(landing)/   # Pages (tools, wiki, guides)
├── config/locale/messages/   # Translations (en, zh)
├── data/bbb/                 # Structured game data
├── shared/
│   ├── blocks/bbb/           # BBB-specific UI blocks
│   ├── lib/calculator/       # Calculator logic
│   └── types/game/           # Game data types
└── themes/default/           # Theme components
game-data/                    # Raw game data (JSON)
```

## Game Data

Game data lives in `game-data/` (raw JSON) and `src/data/bbb/` (app-layer).

Data is sourced from the BBB Official Wiki and community contributions. See [docs/data-sources.md](docs/data-sources.md) for details.

> Game data is provided for reference only. In-game values take precedence.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

Quick version:
1. Fork the repo
2. Create a feature branch
3. Make your changes
4. Run `pnpm lint && pnpm build`
5. Open a PR

## Scripts

| Command | Description |
|---------|-------------|
| `pnpm dev` | Start dev server (Turbopack) |
| `pnpm build` | Production build |
| `pnpm lint` | Run ESLint |
| `pnpm format` | Format with Prettier |
| `pnpm cf:deploy` | Deploy to Cloudflare |

## Security

See [SECURITY.md](SECURITY.md) for vulnerability reporting.

## License

[MIT](LICENSE) — free to use, modify, and distribute.

Game data attribution: BBB Official Wiki & Community Contributors.

---

Built with ☕ for the BBB community.
