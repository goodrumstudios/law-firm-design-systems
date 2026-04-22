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
