---
name: AgroSafe
colors:
  surface: '#fcf9f8'
  surface-dim: '#dcd9d9'
  surface-bright: '#fcf9f8'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f6f3f2'
  surface-container: '#f0edec'
  surface-container-high: '#ebe7e7'
  surface-container-highest: '#e5e2e1'
  on-surface: '#1c1b1b'
  on-surface-variant: '#41493d'
  inverse-surface: '#313030'
  inverse-on-surface: '#f3f0ef'
  outline: '#717a6c'
  outline-variant: '#c0c9ba'
  surface-tint: '#2b6b28'
  primary: '#004307'
  on-primary: '#ffffff'
  primary-container: '#1a5c1a'
  on-primary-container: '#8ed382'
  inverse-primary: '#92d886'
  secondary: '#795900'
  on-secondary: '#ffffff'
  secondary-container: '#ffbf00'
  on-secondary-container: '#6d5000'
  tertiary: '#00430d'
  on-tertiary: '#ffffff'
  tertiary-container: '#015d16'
  on-tertiary-container: '#83d57e'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#adf4a0'
  primary-fixed-dim: '#92d886'
  on-primary-fixed: '#002202'
  on-primary-fixed-variant: '#0e5211'
  secondary-fixed: '#ffdfa0'
  secondary-fixed-dim: '#fbbc00'
  on-secondary-fixed: '#261a00'
  on-secondary-fixed-variant: '#5c4300'
  tertiary-fixed: '#a3f69c'
  tertiary-fixed-dim: '#88d982'
  on-tertiary-fixed: '#002204'
  on-tertiary-fixed-variant: '#005312'
  background: '#fcf9f8'
  on-background: '#1c1b1b'
  surface-variant: '#e5e2e1'
typography:
  headline-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.02em
  headline-lg-mobile:
    fontFamily: Plus Jakarta Sans
    fontSize: 26px
    fontWeight: '700'
    lineHeight: 32px
    letterSpacing: -0.01em
  headline-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 30px
  body-lg:
    fontFamily: Atkinson Hyperlegible Next
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Atkinson Hyperlegible Next
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-bold:
    fontFamily: Atkinson Hyperlegible Next
    fontSize: 14px
    fontWeight: '700'
    lineHeight: 20px
  button-text:
    fontFamily: Plus Jakarta Sans
    fontSize: 16px
    fontWeight: '600'
    lineHeight: 24px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  margin-mobile: 20px
  margin-desktop: 64px
  gutter: 16px
  touch-target: 48px
---

## Brand & Style
The design system is engineered for the Rwandan agricultural landscape, prioritizing high legibility and utility in outdoor environments. The brand personality is rooted in reliability and growth, blending **Corporate Modern** structure with **High-Contrast** accessibility. 

The aesthetic reflects the resilience of the Rwandan terrain—bold, structured, and unapologetically clear. It utilizes heavy-weight typography and a high-contrast color palette to ensure the interface remains functional under direct sunlight. The emotional response is one of security and empowerment, transforming complex agricultural data into actionable, trustworthy intelligence for local farmers and cooperatives.

## Colors
The palette is dominated by **Primary Green (#1a5c1a)**, a deep, earth-toned green that symbolizes vitality and stability. This is paired with **Amber (#FFBF00)**, reserved exclusively for critical alerts, safety tips, and high-priority calls to action.

To ensure maximum accessibility, the system uses a high-contrast neutral scale. The background is a clean white to minimize glare, while text and iconography use a near-black neutral (#121212) to meet WCAG AAA standards. Success states utilize a brighter leaf green, while error states use a high-visibility crimson, ensuring that color-blind users can still navigate via icon-color pairings.

## Typography
This design system employs a dual-font strategy. **Plus Jakarta Sans** is used for headlines to provide a modern, welcoming, and geometric feel. For all functional text, body copy, and labels, **Atkinson Hyperlegible Next** is utilized. This font was specifically chosen to enhance character recognition and readability for users with low vision or those viewing screens in harsh outdoor light.

Typography scales are generous; the minimum body size is set to 16px to accommodate varied literacy and vision levels. Line heights are increased to prevent crowding, and letter spacing is slightly expanded for all label-tier text to ensure clarity at small sizes.

## Layout & Spacing
The layout follows a **Fluid Grid** model with a focus on "Thumb-Zone" ergonomics. On mobile devices, the system uses a 4-column grid with 20px side margins to prevent accidental touches near the screen edges. 

All interactive elements must adhere to a minimum **48px touch target** to accommodate outdoor usage where precision may be limited. Spacing follows an 8px linear scale, ensuring a rhythmic and predictable vertical flow. On larger screens, the content is capped at a maximum width of 800px to maintain comfortable line lengths for reading agricultural reports.

## Elevation & Depth
Depth is communicated through **Tonal Layers** and **Low-Contrast Outlines** rather than heavy shadows. In high-glare environments, shadows often become muddy or invisible. Instead, this design system uses:
1.  **Level 0 (Surface):** Pure white background.
2.  **Level 1 (Cards):** Soft grey (#F5F5F5) background with a 1px stroke (#E0E0E0).
3.  **Level 2 (Active/Floating):** Primary Green borders or subtle, high-spread ambient shadows to indicate interactable floating elements like the Voice Playback button.

This "flat-stack" approach ensures that even on low-quality mobile displays, the hierarchy of information remains distinct.

## Shapes
The shape language is **Rounded**, using a 0.5rem (8px) base radius. This strikes a balance between the organic nature of agriculture and the precision of technology. 

- **Standard Elements:** 8px radius (Cards, Input Fields).
- **Interactive Elements:** 12px radius (Buttons).
- **Status Indicators:** Pill-shaped (fully rounded) for progress bars and tags.

## Components

### Buttons
- **Primary Green:** Solid #1a5c1a background with white text. Used for "Save," "Submit," and "Accept."
- **Amber Accent:** Solid #FFBF00 background with black text. Used for "Emergency," "Get Help," or "Safety Alerts."
- **Voice Playback:** A circular floating button (56px) fixed to the top right, featuring a high-contrast speaker icon.

### Cards & Lists
Cards feature 24px internal padding and a 1px border. Icons within cards must be 32px minimum and use a dual-tone style (Primary Green with an Amber accent point) for the specific categories: Weather, Safety, Community, and Cooperative.

### Form Inputs
Inputs utilize a 16px font size with a 2px bottom border that thickens and changes to Primary Green on focus. Labels are always visible (never hidden as placeholders) to assist cognitive load.

### Navigation & Progress
- **Bottom Navigation:** Five tabs with 24px icons and 12px labels. The active tab is indicated by a Primary Green icon and a 4px top indicator bar.
- **Onboarding Progress:** A segmented pill-shaped bar at the top of the screen. Completed segments are Primary Green; the current segment is Amber; upcoming segments are light grey.

### Accessible Variants
For high-contrast mode, borders increase to 2px solid black, and all Amber backgrounds switch to a "Black-on-Amber" pattern to ensure maximum visibility of warning text.