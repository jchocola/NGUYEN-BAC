---
name: Neon Nebula
colors:
  surface: '#10131a'
  surface-dim: '#10131a'
  surface-bright: '#363940'
  surface-container-lowest: '#0b0e14'
  surface-container-low: '#191c22'
  surface-container: '#1d2026'
  surface-container-high: '#272a31'
  surface-container-highest: '#32353c'
  on-surface: '#e1e2eb'
  on-surface-variant: '#bcc8d1'
  inverse-surface: '#e1e2eb'
  inverse-on-surface: '#2e3037'
  outline: '#86929a'
  outline-variant: '#3d484f'
  surface-tint: '#75d1ff'
  primary: '#92d9ff'
  on-primary: '#003548'
  primary-container: '#00c2ff'
  on-primary-container: '#004c66'
  inverse-primary: '#006688'
  secondary: '#d6baff'
  on-secondary: '#430089'
  secondary-container: '#610fbf'
  on-secondary-container: '#cba9ff'
  tertiary: '#9de429'
  on-tertiary: '#213600'
  tertiary-container: '#84c700'
  on-tertiary-container: '#314e00'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#c2e8ff'
  primary-fixed-dim: '#75d1ff'
  on-primary-fixed: '#001e2b'
  on-primary-fixed-variant: '#004d67'
  secondary-fixed: '#ecdcff'
  secondary-fixed-dim: '#d6baff'
  on-secondary-fixed: '#280057'
  on-secondary-fixed-variant: '#5f07bc'
  tertiary-fixed: '#aef83e'
  tertiary-fixed-dim: '#94da1c'
  on-tertiary-fixed: '#111f00'
  on-tertiary-fixed-variant: '#324f00'
  background: '#10131a'
  on-background: '#e1e2eb'
  surface-variant: '#32353c'
typography:
  display-lg:
    fontFamily: Outfit
    fontSize: 72px
    fontWeight: '700'
    lineHeight: 80px
    letterSpacing: -0.02em
  display-md:
    fontFamily: Outfit
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Outfit
    fontSize: 32px
    fontWeight: '600'
    lineHeight: 40px
  headline-lg-mobile:
    fontFamily: Outfit
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  container-max: 1200px
  gutter: 24px
  section-gap: 120px
  card-padding: 32px
  element-gap: 16px
---

## Brand & Style

This design system is engineered for a high-end personal brand, blending the precision of a professional developer with the vibrant energy of creative technology. It utilizes a **Dark Futuristic** aesthetic, characterized by deep monochromatic backgrounds that allow high-chroma neon accents to command attention.

The personality is innovative, confident, and meticulously structured. It employs **Glassmorphism** for depth—utilizing translucent containers and background blurs—paired with 3D elements that break the 2D plane. The emotional goal is to evoke a sense of technical mastery and "premium craft," making the user feel they are interacting with a high-performance terminal.

## Colors

The palette is anchored in a "Deep Space" neutral scale, avoiding pure black in favor of extremely dark blue-greys to maintain depth and support glass effects.

- **Primary (Cyan):** Used for primary actions, success states, and the "start" of gradients.
- **Secondary (Purple):** Used for creative accents, brand highlights, and the "middle" of gradients.
- **Tertiary (Lime Green):** Used for high-impact calls to action, active indicators, and "end" points of gradients to create a "charging" effect.
- **System States:** Error states should utilize a vibrant Magenta (#FF2E63) to remain consistent with the neon aesthetic.

## Typography

Typography uses a pairing of **Outfit** for expressive headings and **Inter** for functional body text. 

Headlines should occasionally utilize **linear gradients** (Primary to Secondary or Primary to Tertiary) for significant impact. Leading is tight on display text to maintain a modern, "compact" feel. Use `label-sm` for overlines and small technical indicators, often accompanied by a small neon dot icon to indicate activity or status.

## Layout & Spacing

The system follows a **12-column fluid grid** for desktop and a **4-column grid** for mobile. 

- **Vertical Rhythm:** A strict 8px base unit is used. Sections are separated by generous whitespace (`section-gap`) to allow the 3D assets and floating elements room to breathe.
- **Glass Containers:** Content is housed in "Surfaces" with consistent `card-padding`. These surfaces should use an inner margin to ensure background blur effects are visible at the edges of the screen.
- **Mobile Reflow:** For mobile, cards stack vertically, and `display-lg` typography scales down significantly to prevent awkward word wrapping.

## Elevation & Depth

Hierarchy is established through **translucency and glow** rather than traditional shadows.

- **Level 1 (Base):** Deep neutral background (#0B0E14).
- **Level 2 (Containers):** Semi-transparent surfaces (#13171F at 80% opacity) with a `backdrop-filter: blur(12px)`.
- **Level 3 (Interactive):** Elements that hover or are active gain a `box-shadow` that mimics a neon glow using the primary or secondary color at 20-30% opacity with a high blur radius (20px+).
- **Borders:** All containers use a 1px solid border at low opacity (white at 8%) to define the edges against the dark background.

## Shapes

The design system uses a **Rounded** language to soften the "tech" aesthetic and make it feel more approachable.

- **Standard Cards:** 1rem (16px) corner radius.
- **Buttons & Chips:** 2rem (32px) for a "pill" appearance, emphasizing touch-friendly design.
- **Input Fields:** 0.5rem (8px) for a slightly more structured, precise look.
- **Progress Bar Caps:** Fully rounded (pill) ends for both the track and the indicator.

## Components

### Buttons
Primary buttons use a **linear gradient background** (Cyan to Lime) with high-contrast dark text. Secondary buttons are "Ghost" style with a 1px border and a subtle glow on hover.

### Progress Bars
Used for skill sets. The track should be a dark, low-opacity version of the surface color. The filler should be a vibrant gradient. Include a percentage label at the end of the track or floating above the indicator.

### Project Cards
Cards feature a top-aligned image with a slight overlay. The title and tags (chips) sit below. On hover, the 1px border should transition from low-opacity white to a full-color primary gradient.

### 3D Avatar Integration
The avatar should be centered or offset-right in hero sections, placed behind text but in front of decorative background "blobs." Use a circular gradient "halo" behind the 3D head to create separation from the dark background.

### Input Fields
Inputs are dark with a 1px border. On focus, the border glows with the primary color, and the background becomes slightly more opaque.