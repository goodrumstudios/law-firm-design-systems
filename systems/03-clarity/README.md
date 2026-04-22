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
