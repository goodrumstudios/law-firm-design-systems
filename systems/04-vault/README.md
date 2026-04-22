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
