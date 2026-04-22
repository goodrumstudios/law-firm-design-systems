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
