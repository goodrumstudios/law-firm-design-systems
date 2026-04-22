# Law Firm Design Systems

7 full-spec design systems for law firm websites. Built on Tailwind CSS + shadcn/ui. Each system is a standalone starter with its own color tokens, typography, component decisions, and visual direction.

## Systems

| # | Name | Best For | Core Feel |
|---|------|----------|-----------|
| 01 | Cornerstone | Estate planning, family law, general practice | Established, trustworthy, traditional |
| 02 | Edge | Personal injury, criminal defense, DUI | Aggressive, high-contrast, fight-focused |
| 03 | Clarity | Immigration, family law, employment | Approachable, warm, human |
| 04 | Vault | Business law, M&A, high-net-worth estate | Premium, restrained, quietly expensive |
| 05 | Local | Solo general practice, small towns | Neighborly, community-rooted, personal |
| 06 | Current | Mid-size boutique, business law, multiple partners | Modern, editorial, forward-looking |
| 07 | Advocate | Immigration, civil rights, public interest | Mission-driven, accessible, community-focused |

## How to use

Each system folder contains:
- `tailwind.config.js` — drop into any Tailwind project
- `src/styles/tokens.css` — CSS custom properties for all design tokens
- `README.md` — full spec: colors, fonts, components, visual direction, imagery guidance

### Starting a new client project

1. Pick the system that fits the client
2. Copy the system folder into the new client repo
3. Import `tokens.css` into your base stylesheet
4. Use `tailwind.config.js` as the Tailwind config base
5. Build on top

### Using with Claude Design

Feed Claude Design:
- The system `README.md` as context
- The client intake questionnaire
- The `tailwind.config.js` and `tokens.css` files

Claude Design will use the system tokens and component patterns when generating UI.

## Stack

- Tailwind CSS v3
- shadcn/ui
- Google Fonts (all fonts load from Google Fonts CDN)
- Astro, Next.js, or Vite (configs work with any)

## Studio

Built and maintained by Goodrum Studios.
