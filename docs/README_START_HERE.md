# NAFEES — Project handoff

Premium mobile app (iOS + Android, Flutter) for adults 18+: intimacy education, couple relationships, cycle tracking, gamification. Tagline: THE ART OF CONNECTION. Philosophy: Learn. Discover. Connect.

## Current checkpoint (2026-12-15)

Read [PROJECT_STATE.md](PROJECT_STATE.md) and root [AGENTS.md](../AGENTS.md) first. The owner has authorized source study and UX planning before further UI/code. The concrete proposal is [UX_USER_FLOWS.md](UX_USER_FLOWS.md); source coverage is [SOURCE_REVIEW.md](editorial/SOURCE_REVIEW.md). [CONTENT_EXPERIENCE_ARCHITECTURE.md](CONTENT_EXPERIENCE_ARCHITECTURE.md) records the content pipeline. These proposals are awaiting product review; committed documents do not themselves approve new MVP scope.

The earlier audit below describes the React prototype. In the current Flutter repository fonts are bundled and Riverpod is already used. The referenced source ZIP is a historical reference and was absent from the inspected checkout. Do not assume that audit gaps exactly describe current Flutter code.

## Contents

| Path | What it is |
|---|---|
| `docs/NAFEES_MASTER_TECHNICAL_SPECIFICATION.md` | The TZ: PRD + SRS + UX + architecture (v1.1). Product source of truth. |
| `docs/NAFEES_MASTER_DESIGN_SYSTEM.md` | Design system v1.1 (palette, glass, typography, layout, motion, components). |
| `docs/NAFEES_DESIGN_TOKENS.json` | Machine-readable design tokens v1.1 (OKLCH canonical, derived HEX). |
| `docs/NAFEES_CODE_AUDIT.md` | Audit of the Lovable prototype in `source/`. |
| `source/nafees-couple-compass-main.zip` | Lovable prototype (React 19 + TanStack + Tailwind 4). Visual reference for the Home Screen only. |

## Read this before coding

1. The prototype in `source/` is **React/TypeScript**. The target product is **Flutter**. Treat the prototype as the visual reference (tokens, Home Screen layout, assets), not as code to extend.
2. Colour source of truth is `src/styles.css` in the prototype, mirrored in `NAFEES_DESIGN_TOKENS.json`. The older palette in earlier docs (`#54283D`, `#F7F2EB`, `#C6A574`, `#29242A`, `#171319`) is superseded. Do not mix the two.
3. Keep OKLCH values canonical. Flutter has no OKLCH: use the derived HEX values from the tokens file, with alpha separately where listed.
4. Fonts: Cormorant Garamond (display) and Manrope (interface). Self-host them and verify Uzbek Latin (oʻ, gʻ), Cyrillic and English glyphs.
5. Light mode is the default; Dark is a separately tuned theme, not an inversion.
6. The prototype has no backend. Spin results, cycle data, notifications and profile data are all hard-coded demo content.

## Non-negotiables (from the spec)

- Culturally appropriate for Uzbekistan: no explicit erotic or pornographic content; illustrations and abstract shapes only; neutral, scientific-medical language.
- Privacy first: PIN / Face ID, neutral notification text, encryption. Cycle data never goes to analytics or ads and is never shared with the partner automatically.
- Dual consent for every couple activity, withdrawable at any time.
- Languages: Uzbek (Latin), Russian, English. Native editorial review per language.
- Navigation: Home, Discover, Learn, Couple, Profile. Cycle Center is not a tab; it opens from Home and Profile.
- AI Assistant is out of the MVP.

## Suggested stack (spec section 14)

Flutter + Dart, feature-based structure, Riverpod (already implemented), GoRouter, Dio, secure storage, Lottie or Rive. Backend: NestJS, PostgreSQL, Redis. Open decisions are listed in spec section 29.

## Working rules for the agent

- Follow spec section 30. If a request conflicts with the spec, flag the conflict first and change nothing until it is approved.
- Do not make code changes beyond what is asked, and do not break working features.
- Do not present mock data as production-ready.
- Per module: requirements, user flow, UX, UI, technical design, implementation, tests, review, approval.
