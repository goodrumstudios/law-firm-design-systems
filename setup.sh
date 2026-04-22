#!/bin/bash

# Goodrum Studios — Law Firm Design Systems Setup Script
# Run this from inside your law-firm-design-systems repo folder
# Usage: bash setup.sh

echo "Setting up law firm design systems..."

# ============================================================
# ROOT README
# ============================================================

cat > README.md << 'EOF'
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
EOF

# ============================================================
# SYSTEM 01 — CORNERSTONE
# ============================================================

mkdir -p systems/01-cornerstone/src/styles

cat > systems/01-cornerstone/tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        navy: {
          DEFAULT: '#1B2A4A',
          light: '#2D4070',
          dark: '#111C30',
        },
        slate: '#4A5568',
        gold: {
          DEFAULT: '#B8933F',
          light: '#D4AA5A',
          dark: '#8C6E2E',
        },
        cream: '#FAF8F4',
        warm: '#E8E4DC',
        ink: '#1A1A1A',
      },
      fontFamily: {
        display: ['"Playfair Display"', 'Georgia', 'serif'],
        body: ['"Source Serif 4"', 'Georgia', 'serif'],
        ui: ['Inter', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(2.5rem, 5vw, 4rem)', { lineHeight: '1.15', letterSpacing: '-0.02em' }],
        h1: ['clamp(2rem, 4vw, 3rem)', { lineHeight: '1.2', letterSpacing: '-0.015em' }],
        h2: ['clamp(1.5rem, 3vw, 2.25rem)', { lineHeight: '1.25' }],
        h3: ['1.25rem', { lineHeight: '1.35' }],
        body: ['1.0625rem', { lineHeight: '1.75' }],
        small: ['0.875rem', { lineHeight: '1.6' }],
      },
      borderRadius: {
        DEFAULT: '0',
        sm: '0',
        md: '0',
        lg: '2px',
        xl: '4px',
        full: '9999px',
      },
      boxShadow: {
        card: '0 1px 3px 0 rgba(27, 42, 74, 0.08)',
        'card-hover': '0 4px 12px 0 rgba(27, 42, 74, 0.12)',
      },
      spacing: {
        section: '6rem',
        'section-sm': '4rem',
      },
    },
  },
  plugins: [],
}
EOF

cat > systems/01-cornerstone/src/styles/tokens.css << 'EOF'
/* Cornerstone — Design Tokens */

@import url('https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,600;0,700;1,400&family=Source+Serif+4:opsz,wght@8..60,300;8..60,400;8..60,600&family=Inter:wght@400;500;600&display=swap');

:root {
  --color-navy: #1B2A4A;
  --color-navy-light: #2D4070;
  --color-navy-dark: #111C30;
  --color-slate: #4A5568;
  --color-gold: #B8933F;
  --color-gold-light: #D4AA5A;
  --color-gold-dark: #8C6E2E;
  --color-cream: #FAF8F4;
  --color-warm: #E8E4DC;
  --color-ink: #1A1A1A;

  --color-bg: var(--color-cream);
  --color-bg-alt: var(--color-warm);
  --color-bg-dark: var(--color-navy);
  --color-text-primary: var(--color-ink);
  --color-text-secondary: var(--color-slate);
  --color-text-inverse: var(--color-cream);
  --color-accent: var(--color-gold);
  --color-border: var(--color-warm);

  --font-display: 'Playfair Display', Georgia, serif;
  --font-body: 'Source Serif 4', Georgia, serif;
  --font-ui: 'Inter', system-ui, sans-serif;

  --text-hero: clamp(2.5rem, 5vw, 4rem);
  --text-h1: clamp(2rem, 4vw, 3rem);
  --text-h2: clamp(1.5rem, 3vw, 2.25rem);
  --text-h3: 1.25rem;
  --text-body: 1.0625rem;
  --text-small: 0.875rem;

  --leading-hero: 1.15;
  --leading-heading: 1.2;
  --leading-body: 1.75;

  --tracking-tight: -0.02em;
  --tracking-wide: 0.08em;
  --tracking-widest: 0.15em;

  --space-section: 6rem;
  --space-section-sm: 4rem;

  --border-radius: 0;
  --shadow-card: 0 1px 3px 0 rgba(27, 42, 74, 0.08);
  --shadow-card-hover: 0 4px 12px 0 rgba(27, 42, 74, 0.12);

  --btn-primary-bg: var(--color-gold);
  --btn-primary-text: #ffffff;
  --btn-primary-hover: var(--color-gold-dark);
  --btn-secondary-border: var(--color-gold);
  --btn-secondary-text: var(--color-gold);
  --nav-bg: var(--color-navy);
  --nav-text: var(--color-cream);
  --nav-active: var(--color-gold);
  --footer-bg: var(--color-navy);
  --footer-text: var(--color-cream);
  --accent-rule-color: var(--color-gold);
  --accent-rule-width: 60px;
  --accent-rule-height: 2px;
}

body {
  font-family: var(--font-body);
  font-size: var(--text-body);
  line-height: var(--leading-body);
  color: var(--color-text-primary);
  background-color: var(--color-bg);
}

h1, h2, h3, h4, h5, h6 {
  font-family: var(--font-display);
  line-height: var(--leading-heading);
}

.accent-rule {
  display: block;
  width: var(--accent-rule-width);
  height: var(--accent-rule-height);
  background-color: var(--accent-rule-color);
  margin-bottom: 1.5rem;
}
EOF

cat > systems/01-cornerstone/README.md << 'EOF'
# 01 — Cornerstone

**Positioning:** The established firm. Serious, trustworthy, rooted. Feels like it has been here 30 years and will be here 30 more.

**Best for:** General practice, estate planning, family law, probate, elder law. Firms that have been around a while. Solo attorneys who want to look established beyond their age.

---

## Color Palette

| Role | Name | Hex |
|------|------|-----|
| Primary | Deep Navy | `#1B2A4A` |
| Secondary | Warm Slate | `#4A5568` |
| Accent | Aged Gold | `#B8933F` |
| Surface | Cream | `#FAF8F4` |
| Neutral Light | Warm Gray | `#E8E4DC` |
| Text | Near Black | `#1A1A1A` |

## Typography

- **Headings:** Playfair Display — serif, authoritative, classic
- **Body:** Source Serif 4 — readable serif, keeps the serious tone
- **UI only:** Inter — nav items, labels, badges only

## Buttons
- Primary: solid gold, white text, sharp corners. Hover: gold-dark.
- Secondary: 1px gold border, gold text, transparent. Hover: fills gold.
- Never rounded. `rounded-none` everywhere.

## Cards
- Cream background, 1px warm-gray border, no radius, shadow-card.
- Practice area cards: gold left-border accent, 4px.

## Navigation
- Dark navy bar. Links uppercase, letter-spaced, Inter.
- Hover: gold underline, not background highlight.
- Mobile: full-screen navy overlay.

## Hero
- Dark navy background. Large Playfair headline in white/cream.
- Gold accent rule above headline: 2px, 60px wide, left-aligned.
- Single CTA only. Never two hero CTAs.

## Visual Direction
- Real photography only. No stock lawyers.
- Generous whitespace. Space signals confidence.
- No rounded corners, no gradients, no sans-serif headings.
- Gold rule lines on section transitions, always left-aligned.

## Imagery
Unsplash search terms: "law library dark wood", "courthouse steps wide", "legal document close-up"
Treatment: `filter: sepia(0.2) brightness(0.9)`

## Page Order
Home: Hero > Practice areas (gold left-border cards) > Attorney teaser > Trust section > Testimonial > FAQ > CTA
About: Full-width photo > Firm history > Values
Practice Areas: Individual pages, FAQ mandatory on each

## shadcn Override
```css
:root { --radius: 0rem; }
```
EOF

# ============================================================
# SYSTEM 02 — EDGE
# ============================================================

mkdir -p systems/02-edge/src/styles

cat > systems/02-edge/tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        ink: {
          DEFAULT: '#0D0D0D',
          light: '#1F1F1F',
        },
        charcoal: '#2D2D2D',
        signal: {
          DEFAULT: '#C0392B',
          light: '#E74C3C',
          dark: '#922B21',
        },
        offwhite: '#F5F5F5',
        mid: '#888888',
      },
      fontFamily: {
        display: ['"Barlow Condensed"', 'Impact', 'sans-serif'],
        body: ['"DM Sans"', 'system-ui', 'sans-serif'],
        accent: ['Barlow', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(3.5rem, 8vw, 7rem)', { lineHeight: '0.95', letterSpacing: '-0.02em' }],
        h1: ['clamp(2.5rem, 5vw, 5rem)', { lineHeight: '1.0', letterSpacing: '-0.01em' }],
        h2: ['clamp(1.75rem, 3.5vw, 3rem)', { lineHeight: '1.05' }],
        h3: ['1.375rem', { lineHeight: '1.2' }],
        body: ['1rem', { lineHeight: '1.7' }],
        small: ['0.875rem', { lineHeight: '1.6' }],
      },
      borderRadius: {
        DEFAULT: '0',
        sm: '0',
        md: '0',
        lg: '2px',
        xl: '4px',
        full: '9999px',
      },
    },
  },
  plugins: [],
}
EOF

cat > systems/02-edge/src/styles/tokens.css << 'EOF'
/* Edge — Design Tokens */

@import url('https://fonts.googleapis.com/css2?family=Barlow+Condensed:wght@600;700;800&family=Barlow:wght@400;500;600&family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500&display=swap');

:root {
  --color-ink: #0D0D0D;
  --color-ink-light: #1F1F1F;
  --color-charcoal: #2D2D2D;
  --color-signal: #C0392B;
  --color-signal-light: #E74C3C;
  --color-signal-dark: #922B21;
  --color-offwhite: #F5F5F5;
  --color-mid: #888888;
  --color-white: #FFFFFF;

  --color-bg: var(--color-ink);
  --color-bg-alt: var(--color-ink-light);
  --color-bg-light: var(--color-offwhite);
  --color-text-primary: var(--color-white);
  --color-text-secondary: var(--color-mid);
  --color-accent: var(--color-signal);
  --color-border: var(--color-charcoal);

  --font-display: 'Barlow Condensed', Impact, sans-serif;
  --font-body: 'DM Sans', system-ui, sans-serif;
  --font-accent: 'Barlow', system-ui, sans-serif;

  --text-hero: clamp(3.5rem, 8vw, 7rem);
  --text-h1: clamp(2.5rem, 5vw, 5rem);
  --text-h2: clamp(1.75rem, 3.5vw, 3rem);
  --text-h3: 1.375rem;
  --text-body: 1rem;

  --leading-hero: 0.95;
  --leading-heading: 1.0;
  --leading-body: 1.7;

  --space-section: 6rem;
  --space-section-sm: 4rem;
  --border-radius: 0;

  --btn-primary-bg: var(--color-signal);
  --btn-primary-text: #ffffff;
  --btn-primary-hover: var(--color-signal-dark);
  --btn-secondary-border: #ffffff;
  --btn-secondary-text: #ffffff;
  --nav-bg: var(--color-ink);
  --nav-text: var(--color-white);
  --nav-active: var(--color-signal);
  --footer-bg: var(--color-ink);
  --footer-text: var(--color-mid);
}

body {
  font-family: var(--font-body);
  font-size: var(--text-body);
  line-height: var(--leading-body);
  color: var(--color-text-primary);
  background-color: var(--color-bg);
}

h1, h2, h3, h4, h5, h6 {
  font-family: var(--font-display);
  font-weight: 700;
  text-transform: uppercase;
  line-height: var(--leading-heading);
}
EOF

cat > systems/02-edge/README.md << 'EOF'
# 02 — Edge

**Positioning:** The modern litigator. Sharp, aggressive, confident. For firms where the client is scared and needs to feel like they found someone who fights.

**Best for:** Personal injury, criminal defense, DUI, workers comp, civil litigation.

---

## Color Palette

| Role | Name | Hex |
|------|------|-----|
| Primary | Ink Black | `#0D0D0D` |
| Secondary | Charcoal | `#1F1F1F` |
| Accent | Signal Red | `#C0392B` |
| Surface | Off White | `#F5F5F5` |
| Neutral | Mid Gray | `#888888` |
| Text | White | `#FFFFFF` |

## Typography

- **Headings:** Barlow Condensed Bold/ExtraBold — tall, tight, aggressive
- **Body:** DM Sans — clean, modern, readable
- **Subheadings/UI:** Barlow Regular/Medium

## Buttons
- Primary: solid signal-red, white text, sharp corners, uppercase. Hover: signal-dark.
- Secondary: white border on dark, white text. Hover: fills white, text goes black.
- Size up. Bigger than feels comfortable.

## Cards
- Charcoal on ink backgrounds. Red left-border, 3px. No shadows, no radius.

## Navigation
- Ink black bar. Barlow links, uppercase. Red underline on active.

## Hero
- Full black background. Massive Barlow Condensed headline in white.
- Red accent on a key stat or word.
- Two CTAs: primary red + secondary white outline.

## Stats Section (most important section)
- "$47M Recovered" style. Barlow Condensed, white on black.
- 3-4 stats in a row. As large as possible.

## Visual Direction
- Extreme type scale contrast. Most sections dark or black.
- Red used sparingly — 2-3 places max.
- Documentary-style photography: high contrast, dramatic.
- First name + city only in testimonials. Privacy matters for this audience.

## Imagery
Unsplash: "corporate portrait dramatic light", "lawyer office dark", "silhouette backlit"
Treatment: `filter: contrast(1.15) saturate(0.85)`

## Page Order
Home: Hero > Stats row > Practice areas > "Why hire us" (light section) > Case results > Testimonials > FAQ > Red CTA
Results Page: Dedicated page for case outcomes. This closes the deal.

## shadcn Override
```css
:root { --radius: 0rem; }
```
EOF

# ============================================================
# SYSTEM 03 — CLARITY
# ============================================================

mkdir -p systems/03-clarity/src/styles

cat > systems/03-clarity/tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        teal: {
          DEFAULT: '#1A5276',
          light: '#2471A3',
          dark: '#0E2F44',
          tint: '#EBF5FB',
        },
        terra: {
          DEFAULT: '#C4622D',
          light: '#D4793F',
          dark: '#9C4E24',
        },
        dove: '#6B7280',
        ink: '#1F2937',
        sky: '#EBF5FB',
      },
      fontFamily: {
        display: ['Lora', 'Georgia', 'serif'],
        body: ['"Nunito Sans"', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(2.25rem, 4.5vw, 3.5rem)', { lineHeight: '1.2', letterSpacing: '-0.015em' }],
        h1: ['clamp(1.875rem, 3.5vw, 2.75rem)', { lineHeight: '1.25' }],
        h2: ['clamp(1.5rem, 2.5vw, 2rem)', { lineHeight: '1.3' }],
        h3: ['1.25rem', { lineHeight: '1.4' }],
        body: ['1.0625rem', { lineHeight: '1.8' }],
        small: ['0.875rem', { lineHeight: '1.65' }],
      },
      borderRadius: {
        DEFAULT: '0.5rem',
        sm: '0.375rem',
        md: '0.5rem',
        lg: '0.75rem',
        xl: '1rem',
        '2xl': '1.5rem',
        full: '9999px',
      },
      boxShadow: {
        card: '0 1px 4px 0 rgba(26, 82, 118, 0.08)',
        'card-hover': '0 6px 16px 0 rgba(26, 82, 118, 0.14)',
      },
    },
  },
  plugins: [],
}
EOF

cat > systems/03-clarity/src/styles/tokens.css << 'EOF'
/* Clarity — Design Tokens */

@import url('https://fonts.googleapis.com/css2?family=Lora:ital,wght@0,400;0,600;0,700;1,400&family=Nunito+Sans:opsz,wght@6..12,300;6..12,400;6..12,600;6..12,700&display=swap');

:root {
  --color-teal: #1A5276;
  --color-teal-light: #2471A3;
  --color-teal-dark: #0E2F44;
  --color-teal-tint: #EBF5FB;
  --color-terra: #C4622D;
  --color-terra-light: #D4793F;
  --color-terra-dark: #9C4E24;
  --color-dove: #6B7280;
  --color-ink: #1F2937;
  --color-white: #FEFEFE;

  --color-bg: var(--color-white);
  --color-bg-alt: var(--color-teal-tint);
  --color-bg-dark: var(--color-teal);
  --color-text-primary: var(--color-ink);
  --color-text-secondary: var(--color-dove);
  --color-text-inverse: #ffffff;
  --color-accent: var(--color-terra);
  --color-border: #E5E7EB;

  --font-display: 'Lora', Georgia, serif;
  --font-body: 'Nunito Sans', system-ui, sans-serif;

  --text-hero: clamp(2.25rem, 4.5vw, 3.5rem);
  --text-h1: clamp(1.875rem, 3.5vw, 2.75rem);
  --text-h2: clamp(1.5rem, 2.5vw, 2rem);
  --text-h3: 1.25rem;
  --text-body: 1.0625rem;

  --leading-hero: 1.2;
  --leading-heading: 1.25;
  --leading-body: 1.8;

  --space-section: 5rem;
  --space-section-sm: 3.5rem;
  --border-radius: 0.5rem;

  --btn-primary-bg: var(--color-terra);
  --btn-primary-text: #ffffff;
  --btn-primary-hover: var(--color-terra-dark);
  --btn-secondary-border: var(--color-teal);
  --btn-secondary-text: var(--color-teal);
  --nav-bg: #ffffff;
  --nav-text: var(--color-ink);
  --nav-active: var(--color-teal);
  --footer-bg: var(--color-teal-dark);
  --footer-text: #ffffff;
}

body {
  font-family: var(--font-body);
  font-size: var(--text-body);
  line-height: var(--leading-body);
  color: var(--color-text-primary);
  background-color: var(--color-bg);
}

h1, h2, h3, h4, h5, h6 {
  font-family: var(--font-display);
  line-height: var(--leading-heading);
}
EOF

cat > systems/03-clarity/README.md << 'EOF'
# 03 — Clarity

**Positioning:** The approachable expert. Warm but credentialed. For firms where the client is emotionally stressed and needs to feel taken care of, not intimidated.

**Best for:** Immigration, family law, employment law, landlord-tenant, bankruptcy.

---

## Color Palette

| Role | Name | Hex |
|------|------|-----|
| Primary | Deep Teal | `#1A5276` |
| Secondary | Warm White | `#FEFEFE` |
| Accent | Soft Terracotta | `#C4622D` |
| Surface | Sky Tint | `#EBF5FB` |
| Neutral | Dove Gray | `#6B7280` |
| Text | Near Black | `#1F2937` |

## Typography

- **Headings:** Lora — warm serif, approachable but credentialed
- **Body/UI:** Nunito Sans — open, round, readable

## Buttons
- Primary: terracotta, white, `rounded-lg`. Secondary: teal border, teal text.

## Cards
- White, 1px gray border, `rounded-xl`, shadow-card. Hover: shadow lift.
- Practice area cards: teal top border, 3px.

## Hero
- Light background. Attorney photo right, `rounded-2xl`. Empathetic headline left.
- Lead with the client's problem, not the firm's credentials.

## Process Section (required on every page)
- Numbered 1-2-3 steps with teal circle numbers.
- Tells the client what happens after they call. Lowers anxiety.

## Visual Direction
- Light and open. White space = "we have time for you."
- Attorney face on homepage is non-negotiable.
- Rounded corners everywhere. Nothing sharp.
- Short paragraphs. No dense copy blocks.
- No courtrooms, no gavels, no scales of justice.

## Imagery
Unsplash: "consultation meeting warm light", "diverse professional portrait", "warm office natural light"
Treatment: `filter: brightness(1.05) saturate(0.95)`
Image shape: `rounded-2xl` consistently.

## Page Order
Home: Light hero with attorney photo > How it works (3 steps) > Practice areas > Attorney teaser > Testimonials > FAQ > Contact ("Confidential. No obligation.")
Contact: Warm language. "Tell us what's going on."

## shadcn Override
```css
:root { --radius: 0.5rem; }
```
EOF

# ============================================================
# SYSTEM 04 — VAULT
# ============================================================

mkdir -p systems/04-vault/src/styles

cat > systems/04-vault/tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        obsidian: '#141414',
        ivory: '#FAFAF8',
        gold: {
          DEFAULT: '#C9A84C',
          light: '#DEC068',
          muted: '#A8893A',
        },
        linen: '#F0EDE6',
        stone: '#9B9589',
        feather: '#E2DDD6',
      },
      fontFamily: {
        display: ['"Cormorant Garamond"', 'Georgia', 'serif'],
        body: ['Jost', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(3rem, 5.5vw, 5rem)', { lineHeight: '1.1', letterSpacing: '-0.03em' }],
        h1: ['clamp(2.25rem, 4vw, 3.75rem)', { lineHeight: '1.15', letterSpacing: '-0.02em' }],
        h2: ['clamp(1.625rem, 2.5vw, 2.5rem)', { lineHeight: '1.2', letterSpacing: '-0.01em' }],
        h3: ['1.25rem', { lineHeight: '1.3', letterSpacing: '0.01em' }],
        body: ['0.9375rem', { lineHeight: '1.85', letterSpacing: '0.01em' }],
        caption: ['0.75rem', { lineHeight: '1.5', letterSpacing: '0.08em' }],
      },
      borderRadius: {
        DEFAULT: '0',
        sm: '0',
        md: '0',
        lg: '0',
        xl: '0',
        full: '9999px',
      },
      letterSpacing: {
        widest: '0.2em',
        wider: '0.1em',
      },
    },
  },
  plugins: [],
}
EOF

cat > systems/04-vault/src/styles/tokens.css << 'EOF'
/* Vault — Design Tokens */

@import url('https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;0,600;1,300;1,400&family=Jost:wght@300;400;500;600&display=swap');

:root {
  --color-obsidian: #141414;
  --color-ivory: #FAFAF8;
  --color-gold: #C9A84C;
  --color-gold-light: #DEC068;
  --color-gold-muted: #A8893A;
  --color-linen: #F0EDE6;
  --color-stone: #9B9589;
  --color-feather: #E2DDD6;

  --color-bg: var(--color-ivory);
  --color-bg-alt: var(--color-linen);
  --color-bg-dark: var(--color-obsidian);
  --color-text-primary: var(--color-obsidian);
  --color-text-secondary: var(--color-stone);
  --color-text-inverse: var(--color-ivory);
  --color-accent: var(--color-gold);
  --color-border: var(--color-feather);

  --font-display: 'Cormorant Garamond', Georgia, serif;
  --font-body: 'Jost', system-ui, sans-serif;

  --text-hero: clamp(3rem, 5.5vw, 5rem);
  --text-h1: clamp(2.25rem, 4vw, 3.75rem);
  --text-h2: clamp(1.625rem, 2.5vw, 2.5rem);
  --text-h3: 1.25rem;
  --text-body: 0.9375rem;
  --text-caption: 0.75rem;

  --leading-hero: 1.1;
  --leading-heading: 1.15;
  --leading-body: 1.85;

  --space-section: 7rem;
  --space-section-sm: 5rem;
  --border-radius: 0;

  --nav-bg: var(--color-ivory);
  --nav-text: var(--color-obsidian);
  --footer-bg: var(--color-obsidian);
  --footer-text: var(--color-stone);
}

body {
  font-family: var(--font-body);
  font-size: var(--text-body);
  line-height: var(--leading-body);
  color: var(--color-text-primary);
  background-color: var(--color-bg);
  font-weight: 300;
  letter-spacing: 0.01em;
}

h1, h2, h3, h4, h5, h6 {
  font-family: var(--font-display);
  line-height: var(--leading-heading);
  font-weight: 400;
}

.link-underline {
  position: relative;
  text-decoration: none;
  color: var(--color-obsidian);
}

.link-underline::after {
  content: '';
  position: absolute;
  bottom: -2px;
  left: 0;
  width: 0;
  height: 1px;
  background-color: var(--color-gold);
  transition: width 0.3s ease;
}

.link-underline:hover::after {
  width: 100%;
}
EOF

cat > systems/04-vault/README.md << 'EOF'
# 04 — Vault

**Positioning:** The high-value specialist. Premium, refined, quietly expensive. For clients who don't need to be sold — they need to be reassured they found the right firm.

**Best for:** Business/corporate law, M&A, commercial real estate, high-net-worth estate planning, tax law.

---

## Color Palette

| Role | Name | Hex |
|------|------|-----|
| Primary | Obsidian | `#141414` |
| Secondary | Warm White | `#FAFAF8` |
| Accent | Pale Gold | `#C9A84C` |
| Surface | Linen | `#F0EDE6` |
| Neutral | Stone | `#9B9589` |
| Border | Feather | `#E2DDD6` |

## Typography

- **Headings:** Cormorant Garamond — refined old-style serif, high contrast strokes, expensive
- **Body/UI:** Jost — geometric, clean, precise. Light weight (300) for body.

## Buttons
- This system does NOT use filled buttons.
- Primary: text + 1px gold bottom border, Jost medium, uppercase, letter-spaced.
- Hover: gold underline animates in from left. Use `.link-underline` class.
- One exception: final page CTA can have gold border all around. Still not filled.

## Cards
- Pure white, 1px feather border, zero radius, generous padding. No shadows.
- Practice areas as text list with hover underlines. No icon grids.

## Navigation
- White bar, ultra-thin. Logo in Cormorant Garamond, tracked wide.
- Links in Jost light, uppercase, heavily tracked.
- No hamburger icon — use "Menu" wordmark on mobile.

## Hero
- Type only. No photo in hero frame.
- Large Cormorant Garamond headline on warm white.
- Gold thin rule above headline, left-aligned, 40px.
- Italic Cormorant subheadline. One sentence.
- No hero button. Gold scroll-down arrow instead.

## Visual Direction
- Restraint. If it doesn't need to be there, it isn't.
- No animations except hover underline.
- Black-and-white photography with warm tint overlay.
- Press mentions instead of testimonials.
- No stock photography ever.

## Imagery
B&W with slight warm tint: `filter: sepia(0.15) brightness(1.05) grayscale(0.7)`
Sources: editorial portraits, architecture, office interiors. No courtrooms.

## Page Order
Home: Type-only hero > Firm philosophy (one paragraph) > Practice areas (text list) > Attorney names > Press logos > Single CTA
Contact: No form. Phone, email, address, hours only.

## shadcn Override
```css
:root { --radius: 0rem; }
```
Create a `ghost-gold` button variant — border-bottom only, no fill.
EOF

# ============================================================
# SYSTEM 05 — LOCAL
# ============================================================

mkdir -p systems/05-local/src/styles

cat > systems/05-local/tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        forest: {
          DEFAULT: '#2C5F2E',
          light: '#3D7A40',
          dark: '#1C3E1D',
          tint: '#EEF4EE',
        },
        rust: {
          DEFAULT: '#B5451B',
          light: '#CC5522',
          dark: '#8C3515',
        },
        taupe: '#7A6F64',
        moss: '#C8D8C8',
        cream: '#FFFDF8',
      },
      fontFamily: {
        display: ['"Libre Baskerville"', 'Georgia', 'serif'],
        body: ['Mulish', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(2rem, 4vw, 3.25rem)', { lineHeight: '1.25' }],
        h1: ['clamp(1.75rem, 3vw, 2.75rem)', { lineHeight: '1.3' }],
        h2: ['clamp(1.375rem, 2.5vw, 2rem)', { lineHeight: '1.35' }],
        h3: ['1.125rem', { lineHeight: '1.4' }],
        body: ['1rem', { lineHeight: '1.8' }],
        small: ['0.875rem', { lineHeight: '1.65' }],
      },
      borderRadius: {
        DEFAULT: '0.375rem',
        sm: '0.25rem',
        md: '0.375rem',
        lg: '0.5rem',
        xl: '0.75rem',
        full: '9999px',
      },
      boxShadow: {
        card: '0 1px 3px 0 rgba(44, 95, 46, 0.08)',
        'card-hover': '0 4px 12px 0 rgba(44, 95, 46, 0.12)',
      },
    },
  },
  plugins: [],
}
EOF

cat > systems/05-local/src/styles/tokens.css << 'EOF'
/* Local — Design Tokens */

@import url('https://fonts.googleapis.com/css2?family=Libre+Baskerville:ital,wght@0,400;0,700;1,400&family=Mulish:wght@300;400;500;600;700&display=swap');

:root {
  --color-forest: #2C5F2E;
  --color-forest-light: #3D7A40;
  --color-forest-dark: #1C3E1D;
  --color-forest-tint: #EEF4EE;
  --color-rust: #B5451B;
  --color-rust-light: #CC5522;
  --color-rust-dark: #8C3515;
  --color-taupe: #7A6F64;
  --color-moss: #C8D8C8;
  --color-cream: #FFFDF8;

  --color-bg: var(--color-cream);
  --color-bg-alt: var(--color-forest-tint);
  --color-bg-dark: var(--color-forest);
  --color-text-primary: #1C1C1C;
  --color-text-secondary: var(--color-taupe);
  --color-text-inverse: var(--color-cream);
  --color-accent: var(--color-rust);
  --color-border: var(--color-moss);

  --font-display: 'Libre Baskerville', Georgia, serif;
  --font-body: 'Mulish', system-ui, sans-serif;

  --text-hero: clamp(2rem, 4vw, 3.25rem);
  --text-h1: clamp(1.75rem, 3vw, 2.75rem);
  --text-h2: clamp(1.375rem, 2.5vw, 2rem);
  --text-h3: 1.125rem;
  --text-body: 1rem;

  --leading-hero: 1.25;
  --leading-heading: 1.3;
  --leading-body: 1.8;

  --space-section: 5rem;
  --space-section-sm: 3.5rem;
  --border-radius: 0.375rem;

  --btn-primary-bg: var(--color-forest);
  --btn-primary-text: #ffffff;
  --btn-primary-hover: var(--color-forest-dark);
  --btn-secondary-border: var(--color-rust);
  --btn-secondary-text: var(--color-rust);
  --nav-bg: #ffffff;
  --nav-text: #1C1C1C;
  --nav-active: var(--color-forest);
  --footer-bg: var(--color-forest-dark);
  --footer-text: var(--color-cream);
}

body {
  font-family: var(--font-body);
  font-size: var(--text-body);
  line-height: var(--leading-body);
  color: var(--color-text-primary);
  background-color: var(--color-bg);
}

h1, h2, h3, h4, h5, h6 {
  font-family: var(--font-display);
  line-height: var(--leading-heading);
}
EOF

cat > systems/05-local/README.md << 'EOF'
# 05 — Local

**Positioning:** The neighborhood firm. Familiar, unpretentious, rooted in the community. The personal relationship and local roots ARE the differentiator.

**Best for:** Solo practitioners in small-to-mid towns, general practice attorneys.

---

## Color Palette

| Role | Name | Hex |
|------|------|-----|
| Primary | Forest | `#2C5F2E` |
| Secondary | Warm White | `#FFFDF8` |
| Accent | Rust | `#B5451B` |
| Surface | Sage Tint | `#EEF4EE` |
| Neutral | Warm Taupe | `#7A6F64` |
| Border | Soft Moss | `#C8D8C8` |

## Typography

- **Headings:** Libre Baskerville — sturdy, readable, dependable
- **Body/UI:** Mulish — clean, warm character

## Buttons
- Primary: forest green, white, `rounded-md`. Secondary: rust border, rust text.

## Cards
- White, 1px moss border, `rounded-lg`, shadow-card.
- Practice area cards: forest top bar, 3px.

## Hero
- Forest background if limited photography. Warm white if good photography exists.
- Subheadline always includes: "Serving [City] and surrounding areas since [year]."

## Community Section (unique to this system)
- Attorney's ties to the area. Chamber, sponsorships, local events.
- Photo of attorney in the community if available.
- This is what separates this firm from any distant corporate alternative.

## Visual Direction
- Name the specific town. Show it. This is a local firm.
- Candid photos of actual office, real desk, real bookshelf.
- Attorney face early and prominently.
- Warm, not cold. Nothing corporate or polished-looking.

## Imagery
Unsplash: "small town main street", "warm office consultation", "professional handshake warm light"
Treatment: `filter: brightness(1.05) saturate(0.9)`

## Page Order
Home: Hero > Local trust stats (years, cases, community) > Practice areas > Community section > Testimonials (include client city) > FAQ > Contact with Google Maps embed
About: Long personal bio. Why they stayed in this town.

## shadcn Override
```css
:root { --radius: 0.375rem; }
```
EOF

# ============================================================
# SYSTEM 06 — CURRENT
# ============================================================

mkdir -p systems/06-current/src/styles

cat > systems/06-current/tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        slate: {
          DEFAULT: '#2B3A52',
          light: '#3D5068',
          dark: '#1C2738',
        },
        electric: {
          DEFAULT: '#2563EB',
          light: '#3B82F6',
          dark: '#1D4ED8',
        },
        cool: '#F8FAFC',
        muted: '#64748B',
        border: '#E2E8F0',
      },
      fontFamily: {
        display: ['Fraunces', 'Georgia', 'serif'],
        body: ['"Plus Jakarta Sans"', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(2.5rem, 5vw, 4.5rem)', { lineHeight: '1.15', letterSpacing: '-0.025em' }],
        h1: ['clamp(2rem, 4vw, 3.5rem)', { lineHeight: '1.2', letterSpacing: '-0.02em' }],
        h2: ['clamp(1.5rem, 2.75vw, 2.25rem)', { lineHeight: '1.25' }],
        h3: ['1.25rem', { lineHeight: '1.35' }],
        body: ['1rem', { lineHeight: '1.75' }],
        small: ['0.875rem', { lineHeight: '1.6' }],
      },
      borderRadius: {
        DEFAULT: '0.5rem',
        sm: '0.375rem',
        md: '0.5rem',
        lg: '0.75rem',
        xl: '1rem',
        '2xl': '1.5rem',
        full: '9999px',
      },
      boxShadow: {
        card: '0 1px 3px 0 rgba(43, 58, 82, 0.08)',
        'card-hover': '0 8px 24px 0 rgba(43, 58, 82, 0.12)',
        nav: '0 1px 4px 0 rgba(43, 58, 82, 0.08)',
      },
    },
  },
  plugins: [],
}
EOF

cat > systems/06-current/src/styles/tokens.css << 'EOF'
/* Current — Design Tokens */

@import url('https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght@0,9..144,300;0,9..144,400;0,9..144,600;0,9..144,700;1,9..144,400&family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap');

:root {
  --color-slate: #2B3A52;
  --color-slate-light: #3D5068;
  --color-slate-dark: #1C2738;
  --color-electric: #2563EB;
  --color-electric-light: #3B82F6;
  --color-electric-dark: #1D4ED8;
  --color-cool: #F8FAFC;
  --color-muted: #64748B;
  --color-border: #E2E8F0;
  --color-white: #FFFFFF;
  --color-ink: #0F172A;

  --color-bg: var(--color-white);
  --color-bg-alt: var(--color-cool);
  --color-bg-dark: var(--color-slate);
  --color-text-primary: var(--color-ink);
  --color-text-secondary: var(--color-muted);
  --color-text-inverse: #ffffff;
  --color-accent: var(--color-electric);
  --color-border-default: var(--color-border);

  --font-display: 'Fraunces', Georgia, serif;
  --font-body: 'Plus Jakarta Sans', system-ui, sans-serif;

  --text-hero: clamp(2.5rem, 5vw, 4.5rem);
  --text-h1: clamp(2rem, 4vw, 3.5rem);
  --text-h2: clamp(1.5rem, 2.75vw, 2.25rem);
  --text-h3: 1.25rem;
  --text-body: 1rem;

  --leading-hero: 1.15;
  --leading-heading: 1.2;
  --leading-body: 1.75;

  --space-section: 5.5rem;
  --space-section-sm: 4rem;
  --border-radius: 0.5rem;
  --border-radius-pill: 9999px;

  --btn-primary-bg: var(--color-electric);
  --btn-primary-text: #ffffff;
  --btn-primary-hover: var(--color-electric-dark);
  --btn-primary-radius: 9999px;
  --btn-secondary-border: var(--color-slate);
  --btn-secondary-text: var(--color-slate);
  --btn-secondary-radius: 9999px;
  --nav-bg: var(--color-white);
  --nav-text: var(--color-ink);
  --nav-active: var(--color-electric);
  --footer-bg: var(--color-slate-dark);
  --footer-text: var(--color-cool);
}

body {
  font-family: var(--font-body);
  font-size: var(--text-body);
  line-height: var(--leading-body);
  color: var(--color-text-primary);
  background-color: var(--color-bg);
}

h1, h2, h3, h4, h5, h6 {
  font-family: var(--font-display);
  line-height: var(--leading-heading);
}
EOF

cat > systems/06-current/README.md << 'EOF'
# 06 — Current

**Positioning:** The modern boutique. Sophisticated and contemporary. Looks like a forward-thinking practice, not a legacy institution.

**Best for:** Mid-size boutique firms, business law with younger partners, firms that want to look modern without losing credibility.

---

## Color Palette

| Role | Name | Hex |
|------|------|-----|
| Primary | Slate Blue | `#2B3A52` |
| Secondary | Pure White | `#FFFFFF` |
| Accent | Electric Blue | `#2563EB` |
| Surface | Cool Gray | `#F8FAFC` |
| Neutral | Muted Gray | `#64748B` |
| Border | Light Gray | `#E2E8F0` |

## Typography

- **Headings:** Fraunces — optical serif, distinctive character, not traditional not trendy
- **Body/UI:** Plus Jakarta Sans — clean, slightly warm geometric

## Buttons
- Primary: electric blue, white text, `rounded-full` (pill). Hover: electric-dark.
- Secondary: slate border, slate text, pill.
- The pill button against Fraunces serif creates intentional tension that reads as boutique.

## Cards
- White, 1px border-gray, `rounded-2xl`, shadow-card. Hover: shadow lift.
- Team cards: rectangle photo top, no circle crop.
- Service cards: line icon (not filled), title, one sentence.

## Navigation
- White bar. On scroll: shadow-nav appears.
- CTA pill button in nav, electric blue.

## Hero
- White background. Large Fraunces heading, electric blue accent on one word.
- Team/office photo right, `rounded-2xl`. Two CTAs: electric pill + slate outline pill.

## Insights Section (important)
- Featured blog posts as editorial cards. Fraunces headline, author, date.
- Mid-size firms that publish look smarter than those that don't.

## Visual Direction
- Clean but not sterile. Electric blue used in 3-4 places max.
- No old law firm aesthetics — no dark wood, no gold seals.
- Team photography is essential. Consistent background and lighting.

## Imagery
Unsplash: "modern office architecture", "team meeting bright light", "professional collaboration"
Blue-leaning tones preferred.

## Page Order
Home: White hero > Services grid > Firm philosophy > Team teaser > Featured insights > Testimonials > CTA
Team Page: Full grid, consistent photography, bios, "Schedule a consultation" per attorney
Insights: Editorial layout, headline-forward cards

## shadcn Override
```css
:root { --radius: 0.5rem; }
```
Override button component to `rounded-full`.
EOF

# ============================================================
# SYSTEM 07 — ADVOCATE
# ============================================================

mkdir -p systems/07-advocate/src/styles

cat > systems/07-advocate/tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        plum: {
          DEFAULT: '#3D1A5E',
          light: '#5A2D82',
          dark: '#280E3F',
          tint: '#F3EEF8',
        },
        amber: {
          DEFAULT: '#E07B39',
          light: '#EB9557',
          dark: '#C0622A',
        },
        warm: '#6B6570',
        lilac: '#D5C9E2',
        parchment: '#FDFCFB',
      },
      fontFamily: {
        display: ['Spectral', 'Georgia', 'serif'],
        body: ['"IBM Plex Sans"', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(2.25rem, 4.5vw, 4rem)', { lineHeight: '1.2', letterSpacing: '-0.02em' }],
        h1: ['clamp(1.875rem, 3.5vw, 3rem)', { lineHeight: '1.25' }],
        h2: ['clamp(1.5rem, 2.5vw, 2.25rem)', { lineHeight: '1.3' }],
        h3: ['1.25rem', { lineHeight: '1.4' }],
        body: ['1rem', { lineHeight: '1.8' }],
        small: ['0.875rem', { lineHeight: '1.65' }],
      },
      borderRadius: {
        DEFAULT: '0.5rem',
        sm: '0.375rem',
        md: '0.5rem',
        lg: '0.75rem',
        xl: '1rem',
        full: '9999px',
      },
      boxShadow: {
        card: '0 1px 4px 0 rgba(61, 26, 94, 0.08)',
        'card-hover': '0 6px 16px 0 rgba(61, 26, 94, 0.12)',
      },
    },
  },
  plugins: [],
}
EOF

cat > systems/07-advocate/src/styles/tokens.css << 'EOF'
/* Advocate — Design Tokens */

@import url('https://fonts.googleapis.com/css2?family=Spectral:ital,wght@0,300;0,400;0,600;0,700;1,300;1,400&family=IBM+Plex+Sans:ital,wght@0,300;0,400;0,500;0,600;1,400&display=swap');

:root {
  --color-plum: #3D1A5E;
  --color-plum-light: #5A2D82;
  --color-plum-dark: #280E3F;
  --color-plum-tint: #F3EEF8;
  --color-amber: #E07B39;
  --color-amber-light: #EB9557;
  --color-amber-dark: #C0622A;
  --color-warm: #6B6570;
  --color-lilac: #D5C9E2;
  --color-parchment: #FDFCFB;

  --color-bg: var(--color-parchment);
  --color-bg-alt: var(--color-plum-tint);
  --color-bg-dark: var(--color-plum);
  --color-text-primary: #1A0A29;
  --color-text-secondary: var(--color-warm);
  --color-text-inverse: var(--color-parchment);
  --color-accent: var(--color-amber);
  --color-border: var(--color-lilac);

  --font-display: 'Spectral', Georgia, serif;
  --font-body: 'IBM Plex Sans', system-ui, sans-serif;

  --text-hero: clamp(2.25rem, 4.5vw, 4rem);
  --text-h1: clamp(1.875rem, 3.5vw, 3rem);
  --text-h2: clamp(1.5rem, 2.5vw, 2.25rem);
  --text-h3: 1.25rem;
  --text-body: 1rem;

  --leading-hero: 1.2;
  --leading-heading: 1.25;
  --leading-body: 1.8;

  --space-section: 5rem;
  --space-section-sm: 3.5rem;
  --border-radius: 0.5rem;

  --btn-primary-bg: var(--color-amber);
  --btn-primary-text: #ffffff;
  --btn-primary-hover: var(--color-amber-dark);
  --btn-secondary-border: var(--color-plum);
  --btn-secondary-text: var(--color-plum);
  --banner-bg: var(--color-amber);
  --banner-text: #ffffff;
  --nav-bg: var(--color-parchment);
  --nav-text: #1A0A29;
  --nav-active: var(--color-plum);
  --footer-bg: var(--color-plum-dark);
  --footer-text: var(--color-lilac);
}

body {
  font-family: var(--font-body);
  font-size: var(--text-body);
  line-height: var(--leading-body);
  color: var(--color-text-primary);
  background-color: var(--color-bg);
}

h1, h2, h3, h4, h5, h6 {
  font-family: var(--font-display);
  line-height: var(--leading-heading);
}

.urgent-banner {
  background-color: var(--banner-bg);
  color: var(--banner-text);
  font-family: var(--font-body);
  font-size: 0.875rem;
  font-weight: 500;
  text-align: center;
  padding: 0.5rem 1rem;
}
EOF

cat > systems/07-advocate/README.md << 'EOF'
# 07 — Advocate

**Positioning:** The mission-driven firm. Built for attorneys whose entire brand is about who they fight for, not what they charge.

**Best for:** Immigration, civil rights, employment discrimination, housing rights, nonprofit legal aid.

---

## Color Palette

| Role | Name | Hex |
|------|------|-----|
| Primary | Deep Plum | `#3D1A5E` |
| Secondary | Off White | `#FDFCFB` |
| Accent | Warm Amber | `#E07B39` |
| Surface | Lavender Tint | `#F3EEF8` |
| Neutral | Warm Gray | `#6B6570` |
| Border | Soft Lilac | `#D5C9E2` |

## Typography

- **Headings:** Spectral — editorial serif, designed for long-form reading
- **Body/UI:** IBM Plex Sans — open-source, carries "serious work" association

## Buttons
- Primary: amber, white, `rounded-md`. Secondary: plum border, plum text.
- CTA copy matters most here. "Get legal help now" beats "Contact us."

## Urgent Banner (unique to this system)
- Amber bar ABOVE the nav. White text. "Free consultations available — call [number]."
- Class: `.urgent-banner` (defined in tokens.css)

## Hero
- Plum background with white Spectral headline. OR lavender-tint with dark type + photography.
- Headline leads with who you help, not what you do.
- Example: "When the system works against you, you need someone in your corner."

## Impact Section
- Clients served, years of practice, languages spoken, pro bono hours.
- NOT dollar amounts. Numbers here = access and community impact.

## Languages Served
- Name every language the firm serves explicitly.
- Plan bilingual hero content and language switcher in nav if needed.
- Build items: `hreflang` tags, `/es/` URL structure, translated FAQ sections.

## Testimonials
- First name + situation only: "Maria, immigration case." Privacy is real here.
- Use longer quotes. This audience connects through story.

## Visual Direction
- People photography. Real clients (with permission) or consultation photos.
- "Case Stories" section — real narratives, not just wins.
- Editorial layout — more nonprofit annual report than corporate law firm.
- No intimidating aesthetics, no aggression language, no price-forward messaging.

## Imagery
Unsplash: "community meeting room", "legal consultation diverse", "advocacy group"
Alternative: simple line illustrations of people in consultation if no photography.

## Page Order
Home: Urgent banner > Hero (mission statement) > Who we help (specific communities) > How we work > Impact numbers > Case stories > Languages served > FAQ > "Get help now" (phone number prominent)
Get Help (replaces Contact): Plain language. "Are you dealing with [A], [B], or [C]? Here's what to do."
Know Your Rights (replaces Blog): Resource section for the community. High AI-discoverability value.

## shadcn Override
```css
:root { --radius: 0.5rem; }
```
EOF

echo ""
echo "All 7 design systems created."
echo ""
echo "Next steps:"
echo "  git add ."
echo "  git commit -m 'Initial commit — 7 law firm design systems'"
echo "  git push origin main"
echo ""
echo "Then link the repo in Claude Design:"
echo "  https://claude.ai/design/p/1fd80ee9-3006-4995-9be2-6ae540b70de6?setup=design-system"
