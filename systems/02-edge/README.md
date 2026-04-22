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
