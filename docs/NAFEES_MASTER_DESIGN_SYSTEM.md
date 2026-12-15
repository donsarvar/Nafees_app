# NAFEES — Master Design System

## Code-derived specification | Version 1.1

**Source audited:** `nafees-couple-compass-main.zip` (Lovable project)
**Primary implementation files:** `src/styles.css`, `src/routes/index.tsx`, `src/routes/__root.tsx`, `src/components/nafees/primitives.tsx`, `src/components/nafees/interactive.tsx`, `src/assets/*`
**Companion file:** `NAFEES_DESIGN_TOKENS.json` (v1.1, generated from the same CSS)
**Method:** static source audit. The application was not built or run, so rendered behaviour (text wrapping, hero legibility, behaviour at 360–430 px) is not verified.

> **Official palette decision.** The OKLCH values implemented in `src/styles.css` are the official NAFEES Master Design System palette and its only canonical colour source. The palette in earlier Master Design System documentation and in section 3.3 of the Master Technical Specification (Burgundy `#54283D`, Ivory `#F7F2EB`, Champagne `#C6A574`, Charcoal `#29242A`, dark Night `#171319`) is **superseded**. The two palettes must not be mixed. HEX values in this document are **derived** from OKLCH for tools that lack OKLCH support; they are reference values, not authoritative.

### Status labels used in this document

| Label | Meaning |
|---|---|
| **[A] Implemented** | Verified in the audited source code |
| **[B] Limitation** | Missing, incomplete or technically problematic in the current source |
| **[C] Recommendation** | Proposed improvement; **not implemented** |

### Changes from v1.0

- Palette decision recorded; hex annotations from CSS comments replaced by derived HEX and moved to an appendix as non-authoritative.
- Added previously undocumented tokens: `--muted`, `--accent`, `--destructive`, `--input`, `--ring`, `--chart-1..5`, `--sidebar-*`, `--shadow-cta`, `--stage`, and the Tailwind radius mapping.
- Documented which tokens the dark theme overrides and which it inherits from light.
- Corrected the component section: only seven primitives are exported; `DiscoveryCard`, `ThemeSelector` and `Stat` are local to `index.tsx`; `BottomNavigation` is inline JSX.
- Completed the Liquid Glass application table (non-utility treatments added).
- Added theme implementation details, measured contrast, and a verified limitations list.

---

## 1. Product and visual identity

**[A]/product direction.** These are product decisions that the Home Screen embodies.

- **Brand:** NAFEES. **Tagline:** THE ART OF CONNECTION. **Philosophy:** Learn · Discover · Connect.
- **Category:** Premium Intimacy & Relationship Wellness. **Audience:** adults 18+.
- **Visual direction:** Adaptive Sensual Luxury × Apple-inspired Liquid Glass × Premium Editorial Minimalism.
- **Platform direction:** mobile-first for iOS and Android. **Default appearance:** Light. Dark is a separately designed theme (not an inversion).
- **Tone:** mature, sophisticated, romantic and tasteful; never vulgar, childish or template-like.
- The existing Home Screen is the visual Master Design System reference.

Core visual principles: warm luminous light-first surfaces; burgundy/ruby as the brand signature; champagne gold as a restrained highlight; editorial serif plus clean sans-serif; glass as a material system rather than a universal card treatment; clear photography and 3D assets that glass overlays must not obscure; refined adult privacy-first mood; avoid cartoon human illustration, generic SaaS dashboards, excessive neon and heavy dark surfaces in Light Mode.

---

## 2. Source map and stack

| File | Responsibility |
|---|---|
| `src/styles.css` | Tokens (`:root`, `.dark`), Tailwind `@theme inline` mapping, utilities (`glass*`, gradients, `shadow-cta`, `no-scrollbar`, `animate-rise`, `animate-float`), reduced-motion rule |
| `src/routes/index.tsx` | Home Screen composition, content, local state, local components, inline bottom navigation, 9 sheets |
| `src/routes/__root.tsx` | Google Fonts `<link>`, `<html lang="en">`, 404 and error components |
| `src/components/nafees/primitives.tsx` | The seven exported primitives |
| `src/components/nafees/interactive.tsx` | Exported `SpinDemo` and `CupsDemo` prototype demos |
| `src/assets/` | Seven image assets |

**Stack [A]** (from `package.json`, `components.json`, `vite.config.ts`): React ^19.2.0, TypeScript ^5.8.3 (strict), Tailwind CSS ^4.2.1 with `@tailwindcss/vite`, shadcn/ui `new-york` style (base colour `slate`, CSS variables on, Lucide icons), Radix UI primitives, `lucide-react` ^0.575.0, TanStack Router 1.170.41 and TanStack Start 1.168.60, Vite 8.1.5, Vitest ^4.1.10, `nitro` 3.0.260603-beta, `@lovable.dev/vite-tanstack-config` 2.26.5.

**Origin [A].** The project is connected to Lovable (README, `AGENTS.md`, `.lovable/project.json`). The README states "Implement exactly the screenshot and nothing else", and gives a live app at `https://nafees-couple-compass.lovable.app`.

**Routing [A].** The generated route tree contains only `/` (plus the root's 404 and error components). One routing test exists (`src/test/app-routing.test.tsx`).

**Backend [A]/[B].** No Supabase, Firebase, database client, `fetch`/axios business call or API integration was found in the audited source. TanStack Start server scaffolding and Nitro build tooling are present as framework infrastructure (a comment in `vite.config.ts` says the Lovable config builds Nitro with a Cloudflare default target; that is not verified here). There is no verified production backend or database.

`src/components/ui/` holds shadcn/ui components, but neither `index.tsx` nor `interactive.tsx` imports any of them.

---

## 3. Official colour palette [A]

Colours are authored as OKLCH custom properties. The OKLCH column is copied verbatim from `src/styles.css`. The HEX column is **derived** (OKLab → sRGB, rounded; gamut-clipped where marked) and is not authoritative. The CSS also contains some hand-written hex comments; they are approximate and listed in Appendix A.

### 3.1 Light theme (`:root`, default)

| Token | Canonical OKLCH | Derived HEX | Role |
|---|---|---|---|
| `--background` | `oklch(0.959 0.011 40)` | `#F8EFEC` | Page background (also behind the app shell via body) |
| `--foreground` | `oklch(0.255 0.06 0)` | `#391522` | Main text |
| `--card` | `oklch(1 0 0)` | `#FFFFFF` | Card surface |
| `--card-foreground` | `oklch(0.255 0.06 0)` | `#391522` | Text on card |
| `--popover` | `oklch(0.985 0.006 30)` | `#FEF9F8` | Popover surface |
| `--popover-foreground` | `oklch(0.255 0.06 0)` | `#391522` | Text on popover |
| `--primary` | `oklch(0.345 0.115 5)` | `#661531` | Burgundy brand primary (light) / light warm primary (dark) |
| `--primary-foreground` | `oklch(0.95 0.015 30)` | `#F8EBE9` | Text on primary |
| `--secondary` | `oklch(0.935 0.025 15)` | `#FAE3E4` | Soft blush surface |
| `--secondary-foreground` | `oklch(0.345 0.115 5)` | `#661531` | Text on secondary |
| `--muted` | `oklch(0.935 0.02 20)` | `#F7E5E4` | Muted surface (shadcn) |
| `--muted-foreground` | `oklch(0.52 0.03 0)` | `#786268` | Secondary text |
| `--accent` | `oklch(0.935 0.025 15)` | `#FAE3E4` | Accent surface (shadcn) |
| `--accent-foreground` | `oklch(0.345 0.115 5)` | `#661531` | Text on accent |
| `--destructive` | `oklch(0.52 0.19 10)` | `#BC1F4F` | Destructive (shadcn); not referenced by the Home Screen |
| `--destructive-foreground` | `oklch(0.98 0 0)` | `#F8F8F8` | Text on destructive; not referenced by the Home Screen |
| `--border` | `oklch(0.89 0.02 10)` | `#E8D6D8` | Borders (global rule applies it to every element) |
| `--input` | `oklch(0.89 0.02 10)` | `#E8D6D8` | Input border (shadcn) |
| `--ring` | `oklch(0.5 0.18 10)` | `#B11F4B` | Focus ring (shadcn) |
| `--ruby` | `oklch(0.5 0.18 10)` | `#B11F4B` | Ruby accent: eyebrows, active nav icon, links, gradients |
| `--rose` | `oklch(0.66 0.12 10)` | `#D07181` | Rose accent |
| `--plum` | `oklch(0.32 0.08 350)` | `#501F38` | Deep plum: sheet backdrop, tonight overlay, desktop ring |
| `--gold` | `oklch(0.77 0.08 65)` | `#D8AA7E` | Champagne accent (restrained highlight) |
| `--blush` | `oklch(0.935 0.025 15)` | `#FAE3E4` | Blush surface: chips, progress track, active nav item |
| `--ivory` | `oklch(0.94 0.015 35)` | `#F5E8E4` | Silk ivory: text on the dark tonight card |
| `--stage` | `oklch(0.88 0.04 12)` | `#F1CDD0` | Backdrop behind the 402px desktop preview frame |
| `--chart-1` | `oklch(0.5 0.18 10)` | `#B11F4B` | Chart colour 1 (shadcn chart tokens; no chart on Home Screen) |
| `--chart-2` | `oklch(0.66 0.12 10)` | `#D07181` | Chart colour 2 |
| `--chart-3` | `oklch(0.77 0.08 65)` | `#D8AA7E` | Chart colour 3 |
| `--chart-4` | `oklch(0.32 0.08 350)` | `#501F38` | Chart colour 4 |
| `--chart-5` | `oklch(0.345 0.115 5)` | `#661531` | Chart colour 5 |
| `--sidebar` | `oklch(0.985 0.006 30)` | `#FEF9F8` | Sidebar surface (shadcn; unused by Home Screen) |
| `--sidebar-foreground` | `oklch(0.255 0.06 0)` | `#391522` | Sidebar text |
| `--sidebar-primary` | `oklch(0.345 0.115 5)` | `#661531` | Sidebar primary |
| `--sidebar-primary-foreground` | `oklch(0.95 0.015 30)` | `#F8EBE9` | Text on sidebar primary |
| `--sidebar-accent` | `oklch(0.935 0.025 15)` | `#FAE3E4` | Sidebar accent |
| `--sidebar-accent-foreground` | `oklch(0.345 0.115 5)` | `#661531` | Text on sidebar accent |
| `--sidebar-border` | `oklch(0.89 0.02 10)` | `#E8D6D8` | Sidebar border |
| `--sidebar-ring` | `oklch(0.5 0.18 10)` | `#B11F4B` | Sidebar focus ring |

### 3.2 Dark theme (`.dark`)

The `.dark` block overrides only some tokens; everything else keeps its light value through the cascade. Dark mode is individually authored, not an inversion.

| Token | Canonical OKLCH | Derived HEX | Source |
|---|---|---|---|
| `--background` | `oklch(0.19 0.045 350)` | `#220A17` | override in `.dark` |
| `--foreground` | `oklch(0.94 0.015 35)` | `#F5E8E4` | override in `.dark` |
| `--card` | `oklch(0.25 0.06 355)` | `#371423` | override in `.dark` |
| `--card-foreground` | `oklch(0.94 0.015 35)` | `#F5E8E4` | override in `.dark` |
| `--popover` | `oklch(0.23 0.055 352)` | `#301020` | override in `.dark` |
| `--popover-foreground` | `oklch(0.94 0.015 35)` | `#F5E8E4` | override in `.dark` |
| `--primary` | `oklch(0.86 0.06 20)` | `#F6C2C1` | override in `.dark` |
| `--primary-foreground` | `oklch(0.25 0.08 0)` | `#3E0C20` | override in `.dark` |
| `--secondary` | `oklch(0.28 0.07 0)` | `#431827` | override in `.dark` |
| `--secondary-foreground` | `oklch(0.94 0.015 35)` | `#F5E8E4` | override in `.dark` |
| `--muted` | `oklch(0.27 0.05 355)` | `#391B28` | override in `.dark` |
| `--muted-foreground` | `oklch(0.74 0.035 15)` | `#C0A2A4` | override in `.dark` |
| `--accent` | `oklch(0.3 0.08 5)` | `#4D1928` | override in `.dark` |
| `--accent-foreground` | `oklch(0.94 0.015 35)` | `#F5E8E4` | override in `.dark` |
| `--destructive` | `oklch(0.52 0.19 10)` | `#BC1F4F` | inherited from light |
| `--destructive-foreground` | `oklch(0.98 0 0)` | `#F8F8F8` | inherited from light |
| `--border` | `oklch(0.94 0.015 35 / 0.12)` | `#F5E8E4` @ 0.12 | override in `.dark` |
| `--input` | `oklch(0.94 0.015 35 / 0.15)` | `#F5E8E4` @ 0.15 | override in `.dark` |
| `--ring` | `oklch(0.66 0.12 10)` | `#D07181` | override in `.dark` |
| `--ruby` | `oklch(0.6 0.17 12)` | `#D14A65` | override in `.dark` |
| `--rose` | `oklch(0.72 0.11 10)` | `#E08795` | override in `.dark` |
| `--plum` | `oklch(0.32 0.08 350)` | `#501F38` | inherited from light |
| `--gold` | `oklch(0.8 0.08 70)` | `#DFB585` | override in `.dark` |
| `--blush` | `oklch(0.3 0.07 0)` | `#491D2C` | override in `.dark` |
| `--ivory` | `oklch(0.94 0.015 35)` | `#F5E8E4` | inherited from light |
| `--stage` | `oklch(0.14 0.035 350)` | `#13040B` | override in `.dark` |
| `--chart-1` | `oklch(0.5 0.18 10)` | `#B11F4B` | inherited from light |
| `--chart-2` | `oklch(0.66 0.12 10)` | `#D07181` | inherited from light |
| `--chart-3` | `oklch(0.77 0.08 65)` | `#D8AA7E` | inherited from light |
| `--chart-4` | `oklch(0.32 0.08 350)` | `#501F38` | inherited from light |
| `--chart-5` | `oklch(0.345 0.115 5)` | `#661531` | inherited from light |
| `--sidebar` | `oklch(0.985 0.006 30)` | `#FEF9F8` | inherited from light |
| `--sidebar-foreground` | `oklch(0.255 0.06 0)` | `#391522` | inherited from light |
| `--sidebar-primary` | `oklch(0.345 0.115 5)` | `#661531` | inherited from light |
| `--sidebar-primary-foreground` | `oklch(0.95 0.015 30)` | `#F8EBE9` | inherited from light |
| `--sidebar-accent` | `oklch(0.935 0.025 15)` | `#FAE3E4` | inherited from light |
| `--sidebar-accent-foreground` | `oklch(0.345 0.115 5)` | `#661531` | inherited from light |
| `--sidebar-border` | `oklch(0.89 0.02 10)` | `#E8D6D8` | inherited from light |
| `--sidebar-ring` | `oklch(0.5 0.18 10)` | `#B11F4B` | inherited from light |

Tokens that **inherit their light value in dark mode** (not redefined in `.dark`): `--destructive`, `--destructive-foreground`, `--plum`, `--ivory`, `--chart-1`, `--chart-2`, `--chart-3`, `--chart-4`, `--chart-5`, `--sidebar`, `--sidebar-foreground`, `--sidebar-primary`, `--sidebar-primary-foreground`, `--sidebar-accent`, `--sidebar-accent-foreground`, `--sidebar-border`, `--sidebar-ring`.

### 3.3 Glass colour tokens

| Token | Light OKLCH | Dark OKLCH | Light derived HEX | Dark derived HEX |
|---|---|---|---|---|
| `--glass` | `oklch(1 0 0 / 0.72)` | `oklch(0.28 0.06 355 / 0.55)` | `#FFFFFF` @ 0.72 | `#3F1B2A` @ 0.55 |
| `--glass-strong` | `oklch(1 0 0 / 0.88)` | `oklch(0.26 0.06 355 / 0.82)` | `#FFFFFF` @ 0.88 | `#3A1625` @ 0.82 |
| `--glass-edge` | `oklch(1 0 0 / 0.75)` | `oklch(1 0 0 / 0.12)` | `#FFFFFF` @ 0.75 | `#FFFFFF` @ 0.12 |

### 3.4 Other tokens

- `--radius`: `1.25rem` (20 px).
- `--shadow-cta`, `--glass-shadow`, `--glass-inner`: see section 8.
- `--stage` is used by `bg-stage` behind the desktop preview frame.

### 3.5 Tailwind colour mapping (`@theme inline`)

`--color-background`, `--color-foreground`, `--color-card`, `--color-card-foreground`, `--color-popover`, `--color-popover-foreground`, `--color-primary`, `--color-primary-foreground`, `--color-secondary`, `--color-secondary-foreground`, `--color-muted`, `--color-muted-foreground`, `--color-accent`, `--color-accent-foreground`, `--color-destructive`, `--color-destructive-foreground`, `--color-border`, `--color-input`, `--color-ring`, `--color-ring-offset-background`, `--color-ruby`, `--color-rose`, `--color-plum`, `--color-gold`, `--color-blush`, `--color-ivory`, `--color-glass`, `--color-glass-strong`, `--color-glass-edge`, `--color-chart-1`, `--color-chart-2`, `--color-chart-3`, `--color-chart-4`, `--color-chart-5`, `--color-sidebar`, `--color-sidebar-foreground`, `--color-sidebar-primary`, `--color-sidebar-primary-foreground`, `--color-sidebar-accent`, `--color-sidebar-accent-foreground`, `--color-sidebar-border`, `--color-sidebar-ring` — each maps to the corresponding custom property (`--color-x: var(--x)`).

---

## 4. Gradients [A]

Preserved verbatim from `src/styles.css`.

### Light

**`--gradient-ruby` (light)**

```css
linear-gradient(135deg, oklch(0.345 0.115 5), oklch(0.5 0.18 10) 60%, oklch(0.62 0.15 12))
```

**`--gradient-blush` (light)**

```css
linear-gradient(160deg, oklch(0.985 0.008 40), oklch(0.935 0.03 15))
```

**`--gradient-page` (light)**

```css
radial-gradient(120% 60% at 100% 0%, oklch(0.92 0.04 12 / 0.9), transparent 60%), radial-gradient(90% 50% at 0% 40%, oklch(0.95 0.03 50 / 0.8), transparent 60%), oklch(0.959 0.011 40)
```

**`--gradient-hero-fade` (light)**

```css
linear-gradient(90deg, oklch(0.959 0.011 40) 25%, oklch(0.959 0.011 40 / 0.6) 50%, transparent 80%)
```


### Dark

**`--gradient-ruby` (dark)**

```css
linear-gradient(135deg, oklch(0.42 0.14 5), oklch(0.56 0.18 10) 60%, oklch(0.66 0.15 14))
```

**`--gradient-blush` (dark)**

```css
linear-gradient(160deg, oklch(0.27 0.06 355), oklch(0.31 0.08 5))
```

**`--gradient-page` (dark)**

```css
radial-gradient(120% 60% at 100% 0%, oklch(0.36 0.12 8 / 0.6), transparent 60%), radial-gradient(90% 50% at 0% 50%, oklch(0.3 0.08 340 / 0.6), transparent 60%), oklch(0.19 0.045 350)
```

**`--gradient-hero-fade` (dark)**

```css
linear-gradient(90deg, oklch(0.19 0.045 350) 25%, oklch(0.19 0.045 350 / 0.6) 50%, transparent 80%)
```


Utilities: `bg-page`, `bg-ruby-gradient`, `bg-blush-gradient`, `bg-hero-fade`, `bg-stage`.

---

## 5. Liquid Glass [A]

### 5.1 Utilities (exact CSS)

```css
.glass {
  background: var(--glass);
  backdrop-filter: blur(20px) saturate(160%);
  border: 1px solid var(--glass-edge);
  box-shadow: var(--glass-shadow), var(--glass-inner);
}
.glass-strong {
  background: var(--glass-strong);
  backdrop-filter: blur(16px) saturate(140%);
  border: 1px solid var(--glass-edge);
  box-shadow: var(--glass-shadow), var(--glass-inner);
}
.glass-sheen { position: relative; overflow: hidden; }
.glass-sheen::before {
  content: ""; position: absolute; inset: 0; pointer-events: none;
  background: radial-gradient(80% 60% at 0% 0%, oklch(1 0 0 / 0.35), transparent 60%),
              radial-gradient(60% 50% at 100% 100%, oklch(0.66 0.12 10 / 0.16), transparent 70%);
  border-radius: inherit;
}
```

### 5.2 Where glass is applied

| Treatment | Components |
|---|---|
| `glass` | Header (only after 12 px scroll, `rounded-b-[24px] border-t-0`), `GlassIconButton`, "IN PROGRESS" chip, bottom navigation, `ThemeSelector` container, cups reveal card |
| `glass glass-sheen` | Today's insight card, `DiscoveryCard`, Couple card |
| `glass-strong` | Article container, Progress card, `GlassButton` |
| `glass-strong glass-sheen` | `Sheet` panel |
| **Not** a glass utility | Tonight inner panel (`border border-glass-edge bg-plum/30 backdrop-blur-md rounded-[22px]`, blur-md = 12 px); Cycle Center card (`bg-blush-gradient` + `border-border`, no blur); sheet list rows (`bg-blush/60 rounded-2xl`); sheet backdrop (`bg-plum/30 backdrop-blur-[2px]`) |

**Rule for future screens.** Use glass for floating navigation, controls, overlays and selected feature surfaces. Use more opaque surfaces for long-form reading text. Do not blur everything.

---

## 6. Typography [A]

| Role | Family | Loaded weights | Weights used in Home Screen |
|---|---|---|---|
| Display | Cormorant Garamond (`--font-display`) | 400, 500, 600, 700; italic 500, 600 | 500 (emphasis `em`), 600 |
| Interface | Manrope (`--font-sans`, body default) | 400, 500, 600, 700 | 400–700 |

Delivery: Google Fonts stylesheet in `__root.tsx`:

`https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,500;0,600;0,700;1,500;1,600&family=Manrope:wght@400;500;600;700&display=swap`

Fonts are **not** bundled locally; glyph coverage for Uzbek Latin, Cyrillic and English is **not verified** [B].

### Observed Home Screen text styles

| Style | Font | Size | Notes |
|---|---|---|---|
| Wordmark | Cormorant | 30 px | line-height 1, weight 600, tracking 0.04em |
| Header tagline | Manrope | 9 px | weight 600, tracking 0.34em, muted-foreground, truncate |
| Eyebrow | Manrope | 10.5 px | weight 600, tracking 0.22em, uppercase, ruby |
| Hero headline | Cormorant | 46 px | line-height 0.98, weight 600; `em` at weight 500 in ruby |
| Hero body | Manrope | 13.5 px | relaxed line-height |
| Section heading | Cormorant | 28 px | line-height 1.05, weight 600 |
| Insight heading | Cormorant | 25 px | tight |
| Tonight heading | Cormorant | 26 px | tight, ivory |
| Couple heading | Cormorant | 27 px | line-height 1.05 |
| Cycle heading | Cormorant | 25 px | tight |
| Article heading | Cormorant | 24 px | tight |
| Discovery title | Cormorant | 22 px | tight |
| Stat value | Cormorant | 30 px (`text-3xl`) | line-height 1, weight 600 |
| Sheet title | Cormorant | 24 px (`text-2xl`) | weight 600, truncate |
| Card body | Manrope | 12, 12.5, 13 px | relaxed or snug |
| Metadata | Manrope | 10, 11, 12 px | |
| Navigation label | Manrope | 11 px | weight 500 |
| Button label | Manrope | 14 px (`text-sm`) | weight 600 |
| Footer tagline | Manrope | 10 px | weight 600, tracking 0.34em |

---

## 7. Layout and responsive behaviour [A]

**App shell** (`index.tsx`):

- Below 640 px (`sm`, Tailwind default, not overridden): `h-[100dvh] w-full`.
- From 640 px: centred preview `w-[402px] h-[874px] max-h-[calc(100vh-4rem)] rounded-[52px]`, `ring-8 ring-plum/80`, `shadow-2xl`, on a `bg-stage` backdrop with 32 px vertical padding.
- Scroll container: full height, vertical scroll, horizontal overflow hidden, `pb-32` (128 px), scrollbars hidden.
- Layering: header `z-30`, bottom navigation `z-40`, sheets `z-50`.

**Header.** `px-5`, top `max(env(safe-area-inset-top), 1rem)`, bottom 12 px; sticky; icon buttons 44 × 44 with 18 px icons.

**Hero.** 460 px high, `-mt-2`; text max width 78 %; image `right-[-30%]`, `w-[95%]`, `object-cover`, `dark:opacity-80`; left-to-right `bg-hero-fade`; 96 px bottom fade.

**Main content.** `px-4` (16 px), sections `space-y-10` (40 px); section heading bottom margin 16 px; discovery grid gap 12 px, cards `p-3.5`, artwork 128 px; Tonight card 300 px; article cover 176 px; Couple grid `minmax(0,1fr) / 120px` with a 160 px image; Cycle grid `110px / minmax(0,1fr)` with a 112 px image.

**Bottom navigation.** `absolute inset-x-3`, bottom `max(env(safe-area-inset-bottom), 0.75rem)`, `grid-cols-5`, `p-1.5`, `rounded-[28px]`, items `min-h-14` (56 px) `rounded-[22px]`.

**Viewport support.** The layout is fluid. The Master Technical Specification requires 360, 375, 390, 402 and 430 px; no breakpoint targets them and they were **not rendered** in this audit [B].

---

## 8. Spacing, radii, borders and shadows [A]

### Radii

CSS: `--radius: 1.25rem` (20 px). Tailwind mapping from `@theme inline`:

| Utility | Value |
|---|---|
| `rounded-sm` | 16 px |
| `rounded-md` | 18 px |
| `rounded-lg` | 20 px |
| `rounded-xl` | 24 px |
| `rounded-2xl` | 28 px |
| `rounded-3xl` | 32 px |
| `rounded-4xl` | 36 px |

Note: because of this mapping, `rounded-2xl` elements (sheet list rows, cups reveal card) are 28 px, not Tailwind's default 16 px.

Arbitrary radii used on the Home Screen: Discovery card 24; Insight, Article, Progress 26; Tonight, Couple, Cycle, bottom navigation, Sheet 28; Tonight inner panel and nav items 22; header (scrolled) bottom 24; desktop frame 52; buttons and icon buttons `rounded-full`.

### Borders

Global rule `* { border-color: var(--color-border) }`. Glass surfaces use `1px solid var(--glass-edge)`; the Cycle card and the progress divider use `border-border`.

### Shadows

- `--glass-shadow` (light): `0 10px 30px -12px oklch(0.345 0.115 5 / 0.22), 0 2px 6px -2px oklch(0.345 0.115 5 / 0.08)`
- `--glass-inner` (light): `inset 0 1px 0 oklch(1 0 0 / 0.9), inset 0 -1px 0 oklch(0.66 0.12 10 / 0.08)`
- `--shadow-cta` (light): `0 12px 28px -10px oklch(0.5 0.18 10 / 0.55)`
- `--glass-shadow` (dark): `0 14px 34px -14px oklch(0 0 0 / 0.6), 0 2px 8px -2px oklch(0 0 0 / 0.3)`
- `--glass-inner` (dark): `inset 0 1px 0 oklch(1 0 0 / 0.1), inset 0 -1px 0 oklch(0.6 0.17 12 / 0.15)`
- `--shadow-cta` (dark): `0 12px 28px -10px oklch(0.6 0.17 12 / 0.5)`

`shadow-cta` is used by `PrimaryButton`, the active `ThemeSelector` item and the Tonight card. Artwork uses Tailwind `drop-shadow-xl`/`2xl`/`lg`.

### Control sizes

Primary and glass buttons `min-h-11` (44 px); `PrimaryButton` `px-5` (20 px), `GlassButton` `px-4` (16 px); `ThemeSelector` items `min-h-11`; progress bar 6 px.

---

## 9. Motion [A]

| Name | Specification |
|---|---|
| `rise` | opacity 0→1, translateY 14 px→0, 700 ms, `cubic-bezier(.2,.7,.2,1)`, fill both |
| `float` | translateY 0 → −6 px → 0, 6 s, ease-in-out, infinite |
| Spin wheel | rotation = previous + 1440° + random 0–359°, 2500 ms, `cubic-bezier(.15,.85,.25,1)`; result shown after 2600 ms |
| Cup reveal | selected cup `translateY(-48px) rotate(-6deg)`, 700 ms; hover lifts 4 px |
| Sheet | panel 500 ms `cubic-bezier(.2,.8,.2,1)`; backdrop 300 ms |
| Progress fill | 700 ms |
| Press feedback | icon buttons scale 0.95; buttons and cards scale 0.98 |

`prefers-reduced-motion: reduce` sets animation and transition durations to 0.01 ms and iteration count to 1. **[B]** The 2600 ms timer that reveals the spin result is not affected.

---

## 10. Image assets [A]

Dimensions and byte sizes were measured from the files; content was inspected visually. The four PNGs contain real transparency (alpha 0–255; roughly 60–69 % of pixels are non-opaque), so `object-contain` is correct for them.

| File | Pixels | Format | Bytes | Alpha | Content | Used in |
|---|---|---|---:|---|---|---|
| `hero-silk.jpg` | 1024×1280 | JPEG | 150,818 | no | Abstract burgundy and blush silk entwined with a champagne-gold ribbon around a ruby glass sphere | Hero (absolute, top-0, right -30%, h-full, w-95%, object-cover, dark:opacity-80; not lazy-loaded) |
| `tonight-silk.jpg` | 1280×768 | JPEG | 91,172 | no | Red rose petals on burgundy/blush satin with blurred candlelight | Tonight's Experience card (h-[300px], object-cover, lazy) and tonight sheet (h-36) |
| `article-hands.jpg` | 1024×768 | JPEG | 86,856 | no | Two hands intertwined on dusty-rose satin | Continue Learning cover (h-44, object-cover, lazy) and article sheet (h-40) |
| `spin-wheel.png` | 816×816 | PNG RGBA | 866,409 | yes (real transparency) | 3D ruby-glass wheel in a champagne-gold frame with a heart gem hub, on a stand | Daily Spin card (animate-float, h-32, object-contain, lazy) and SpinDemo (h-60 w-60, rotated) |
| `mystery-cups.png` | 1024×640 | PNG RGBA | 652,987 | yes (real transparency) | Three ruby-glass cups with gold rims; the middle cup carries a gold heart | Mystery Cups card (scale-125, object-contain, lazy); CupsDemo uses it as a 3-column sprite (background-size 300% auto, positions 0% / 50% / 100% at 55%) |
| `couple-forms.png` | 816×816 | PNG RGBA | 964,397 | yes (real transparency) | Two abstract glass figures, one ruby and one rose-quartz, leaning toward each other | Couple card (animate-float, h-40, object-contain, lazy) and couple sheet (h-40 w-40) |
| `cycle-calendar.png` | 816×816 | PNG RGBA | 681,991 | yes (real transparency) | Minimal frosted-acrylic desk calendar with rose-gold rings and blush dots | Cycle Center card (h-28, object-contain, lazy) and cycle sheet (h-36 w-36) |

**Rules.** Preserve original files and aspect ratios; use `object-cover` only for intentional crops and `object-contain` for transparent 3D objects; keep focal points clear of overlaid text; do not substitute unrelated stock imagery; never use a screenshot as a flat background.

The ZIP does **not** contain a photorealistic adult-couple hero image; the hero is the abstract silk and ruby-sphere asset.

---

## 11. Components

### 11.1 Exported primitives — `primitives.tsx` [A]

Exactly seven are exported:

| Primitive | Classes (verbatim) | Notes |
|---|---|---|
| `GlassIconButton` | `glass relative grid h-11 w-11 shrink-0 place-items-center rounded-full text-primary transition active:scale-95` | 44x44 circle, burgundy icon |
| `PrimaryButton` | `bg-ruby-gradient shadow-cta inline-flex min-h-11 items-center justify-center gap-2 rounded-full px-5 text-sm font-semibold text-primary-foreground transition hover:brightness-110 active:scale-[0.98] dark:text-foreground` | text-sm = 14px; dark theme overrides text colour to --foreground |
| `GlassButton` | `glass-strong inline-flex min-h-11 items-center justify-center gap-2 rounded-full px-4 text-sm font-semibold text-primary transition active:scale-[0.98]` | px-4 = 16px (PrimaryButton is px-5 = 20px) |
| `Eyebrow` | `text-[10.5px] font-semibold tracking-[0.22em] text-ruby uppercase` | default colour ruby; overridable via className |
| `SectionHeading` | `wrapper: mb-4 grid grid-cols-[minmax(0,1fr)_auto] items-end gap-3; h2: font-display text-[28px] leading-[1.05] font-semibold text-primary; sub: mt-1 text-[13px] text-muted-foreground` | optional eyebrow (mb-1), sub text and action slot |
| `ProgressBar` | `track: h-1.5 w-full overflow-hidden rounded-full bg-blush; fill: bg-ruby-gradient h-full rounded-full transition-all duration-700` | value is a 0-100 percentage; 6px high |
| `Sheet` | `root: absolute inset-0 z-50; backdrop: bg-plum/30 backdrop-blur-[2px] transition-opacity duration-300; panel: glass-strong glass-sheen absolute inset-x-2 bottom-2 max-h-[82%] overflow-y-auto rounded-[28px] p-5 pb-6 transition-transform duration-500 ease-[cubic-bezier(.2,.8,.2,1)] no-scrollbar; closed: translate-y-[110%]` | role=dialog + aria-label; root gets aria-hidden when closed; no Escape handler, focus trap, inert or aria-modal |

### 11.2 Exported prototype demos — `interactive.tsx` [A]

`SpinDemo` (6 hard-coded ideas, `Math.random`) and `CupsDemo` (3 hard-coded outcomes chosen by cup index; cups are rendered from `mystery-cups.png` as a 300 % sprite). They are demos, not design primitives.

### 11.3 Local to `index.tsx` [A][B]

- `DiscoveryCard` — `glass glass-sheen flex flex-col rounded-[24px] p-3.5 text-left`, 128 px artwork area, 22 px Cormorant title, 12 px description, 12.5 px ruby CTA. **Not exported.**
- `ThemeSelector` — `glass grid grid-cols-3 gap-1 rounded-full p-1` with `role="radiogroup"`; items `min-h-11`, active item `bg-ruby-gradient shadow-cta`. **Not exported;** used in the Appearance section and the profile sheet.
- `Stat` — 56 px SVG ring (viewBox 52, r 22, stroke 4, ruby on blush) with a 30 px value. **Not exported.**
- `useResolvedTheme` — local hook.

### 11.4 Inline JSX, not a component [B]

`BottomNavigation` is inline JSX inside `Index`: five items (Home, Discover, Learn, Couple, Profile), active item `bg-blush text-primary` with ruby icon at stroke 2.2 (inactive 1.6), `aria-current="page"` on the active item. Home scrolls to top; Couple and Profile open sheets; Discover and Learn only change the active state.

Header, Hero, insight card, Tonight card, article card, Couple card, Cycle Center card and the weekly bars are also inline.

---

## 12. Home Screen structure [A]

1. **Header** — wordmark, tagline, Notifications (with ruby dot) and Profile buttons.
2. **Hero** — eyebrow "Your personal wellness space", headline "Discover the beauty of *connection.*", body, `PrimaryButton` "Today's experience".
3. **Today's insight** — "Understanding creates deeper connection."
4. **A moment to discover** — Daily Spin and Mystery Cups cards.
5. **Tonight's Experience** — "A Night of Deep Connection", ≈ 45 min · For couples.
6. **Continue Learning** — "The Art of Emotional Connection", 6 min read, 42 %, bookmark toggle (local state).
7. **Couple** — "Grow closer, together", "Partner not connected" chip.
8. **Your wellness / Cycle Center** — Private label, "Open Cycle Center".
9. **Your journey** — two `Stat` rings (7 articles explored / 58 %; 3 experiences discovered / 30 %) and a Mon–Sun bar chart (values 40, 70, 25, 0, 85, 55, 15).
10. **Appearance** — `ThemeSelector`, then "LEARN · DISCOVER · CONNECT".
11. **Bottom navigation.**

Sheets (9): notifications, profile, spin, cups, insight, tonight, article, couple, cycle.

All content is hard-coded English demo content (for example profile "Layla", "Member since 2026").

---

## 13. Theme implementation [A][B]

- `Theme = "light" | "dark" | "system"`, default `"light"`, held in `useState` inside `Index`.
- `useResolvedTheme` listens to `matchMedia("(prefers-color-scheme: dark)")`.
- The `dark` class is applied to a **wrapper `<div>`** inside `Index`, not to `<html>` or `<body>`. `@custom-variant dark (&:is(.dark *))` matches descendants of `.dark`.
- **[B]** Theme choice is not persisted (no `localStorage`/`sessionStorage` anywhere in `src`).
- **[B]** Because the class is on a wrapper, `body` keeps the light `--background`, and anything rendered outside the wrapper (portals into `body`, the 404 and error components) does not receive dark tokens.

---

## 14. Accessibility — measured and observed

Contrast was computed (WCAG 2.x) from the derived sRGB values of opaque colours. Translucent glass, gradients over photographs, and text over images (hero text, Tonight card text) were **not measured**.

| Theme | Foreground | Background | Ratio | Normal text (4.5:1) |
|---|---|---|---:|---|
| light | foreground | background | 14.22:1 | pass |
| light | primary | background | 10.81:1 | pass |
| light | muted-foreground | background | 4.95:1 | pass |
| light | ruby | background | 5.86:1 | pass |
| light | rose | background | 2.92:1 | fail |
| light | gold | background | 1.86:1 | fail |
| light | ruby | secondary (blush) | 5.42:1 | pass |
| light | muted-foreground | secondary (blush) | 4.58:1 | pass |
| dark | muted-foreground | background | 7.96:1 | pass |
| dark | primary | background | 11.93:1 | pass |
| dark | ruby | background | 4.34:1 | large-text only |
| dark | ruby | card | 3.79:1 | large-text only |
| light | primary-foreground (PrimaryButton text) | gradient-ruby stop 1 | 10.52:1 | pass |
| light | primary-foreground (PrimaryButton text) | gradient-ruby stop 2 | 5.7:1 | pass |
| light | primary-foreground (PrimaryButton text) | gradient-ruby stop 3 | 3.36:1 | large-text only |
| dark | foreground (PrimaryButton text via dark:text-foreground) | gradient-ruby stop 1 | 7.66:1 | pass |
| dark | foreground (PrimaryButton text via dark:text-foreground) | gradient-ruby stop 2 | 4.28:1 | large-text only |
| dark | foreground (PrimaryButton text via dark:text-foreground) | gradient-ruby stop 3 | 2.8:1 | fail |

Observed gaps **[B]**:

- `Sheet`: no Escape handling, focus trap or `inert`; the root is `aria-hidden` while closed but its buttons stay focusable; `role="dialog"` without `aria-modal`.
- `Eyebrow` (10.5 px, ruby) fails 4.5:1 on dark background and dark cards.
- `PrimaryButton` text over the light end of `--gradient-ruby` is below 4.5:1 in both themes.
- `rose` and `gold` are below 3:1 on the light background and are not suitable for text there.
- Very small text: header tagline 9 px, footer tagline 10 px.
- Spin result timer ignores reduced motion.

**[A]** Positive: reduced-motion CSS rule, 44 px minimum targets for buttons, `aria-label` on icon buttons, `aria-current` on navigation, `role="radiogroup"` on the theme selector.

---

## 15. Identified limitations [B]

1. Theme selection is React state only; not persisted.
2. Dark mode is applied to a wrapper element, not the HTML root.
3. No localization; interface text is hard-coded English; `<html lang="en">`.
4. Only seven primitives are exported from `primitives.tsx`.
5. `DiscoveryCard`, `ThemeSelector` and `Stat` are local components in `index.tsx`.
6. `BottomNavigation` is inline JSX, not a reusable component.
7. `Sheet` needs Escape handling, focus trapping, `inert` behaviour and proper dialog semantics.
8. Some text colour combinations have insufficient WCAG contrast (section 14).
9. Google Fonts are loaded remotely; no local bundling; glyph coverage and licensing unverified.
10. TanStack Start/Nitro scaffolding exists although the product is a frontend prototype.
11. No verified production backend or database integration.
12. Cycle Center privacy and discreet-mode behaviour are not implemented. The cycle sheet says data "stays private on your device", but this is UI copy only; no storage, encryption, PIN or discreet mode exists in the audited code.
13. Only the `/` route exists; navigation mostly toggles active state or opens sheets.
14. Spin results come from client-side `Math.random` over 6 hard-coded ideas; the Master Technical Specification requires server-approved content.
15. Hero and Tonight text legibility over photography is unmeasured.

---

## 16. Recommended future improvements [C] — not implemented

- Persist the theme choice and apply `dark` to the HTML root.
- Add i18n (uz, ru, en) before building more screens.
- Extract `DiscoveryCard`, `ThemeSelector`, `Stat` and a `BottomNavigation` component into the shared layer.
- Rebuild `Sheet` on an accessible dialog foundation (Radix Dialog and vaul are already project dependencies).
- Resolve contrast gaps without altering canonical tokens (for example avoid small ruby text on dark cards; keep rose and gold off text on light surfaces).
- Self-host approved font files and verify Uzbek Latin and Cyrillic coverage.
- Define discreet mode and Cycle Center privacy behaviour before implementing it.
- Honour reduced motion for timed reveals.
- Document loading, empty, error and disabled states for each primitive.

---

## 17. Rules for all future NAFEES screens

These are product decisions that build on the verified implementation.

- Keep the Cormorant Garamond + Manrope pairing.
- Use only the official palette in section 3; never introduce a per-screen colour system and never mix in the superseded palette.
- Keep individually tuned Light and Dark themes; Light is the default.
- Keep the glass definitions, edge treatment, radii and spacing rhythm; apply glass selectively.
- Keep Lucide outline icons and restrained motion.
- Keep mobile-first safe-area behaviour; no desktop-first layouts.
- Keep editorial image quality consistent; no cartoonish or generic illustration styles.
- Reuse exported primitives before inventing new ones; propose any change to this document explicitly.

**Source-of-truth priority:** 1) `src/styles.css`; 2) `src/components/nafees/primitives.tsx`; 3) `src/routes/index.tsx`; 4) `src/assets/`; 5) new decisions only where the system defines nothing.

---

## 18. Remaining uncertainties

- Rendered appearance and behaviour at 360–430 px were not verified.
- Contrast over photographs and translucent glass is unmeasured.
- Font glyph coverage and licensing are unverified.
- Derived HEX values depend on the OKLab→sRGB conversion used; verify in the target tool before relying on them.
- The Master Technical Specification section 3.3 still lists the superseded palette and must be reconciled with this document.
- The Lovable-specific files and error-reporting hook were reviewed only statically.

---

## Appendix A — Non-authoritative hex comments in `styles.css`

These comments are approximations written next to some light tokens. They differ slightly from the values derived from OKLCH and must not be used as colour definitions.

| Token | Hex in CSS comment (approximate, non-authoritative) | Derived HEX |
|---|---|---|
| `--background` | `#F7F0EC` | `#F8EFEC` |
| `--foreground` | `#351522` | `#391522` |
| `--primary` | `#68142F` | `#661531` |
| `--secondary` | `#F8E5E5` | `#FAE3E4` |
| `--muted-foreground` | `#78656B` | `#786268` |
| `--border` | `#EBD7D8` | `#E8D6D8` |
| `--ruby` | `#B51F49` | `#B11F4B` |
| `--rose` | `#D76B80` | `#D07181` |
| `--plum` | `#54203F` | `#501F38` |
| `--gold` | `#D9AC78` | `#D8AA7E` |
| `--ivory` | `#F4E8E3` | `#F5E8E4` |
