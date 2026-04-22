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
