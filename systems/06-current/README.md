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
