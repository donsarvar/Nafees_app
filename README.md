# NAFEES — Mobile App (Flutter)

**THE ART OF CONNECTION** · *Learn. Discover. Connect.*

Premium 18+ Intimacy & Relationship Wellness mobile application (iOS & Android), localized for **O‘zbek (Latin)**, **Русский**, and **English**.

## Documentation (Source of Truth)

- [Master Technical Specification (v1.1)](docs/NAFEES_MASTER_TECHNICAL_SPECIFICATION.md)
- [Master Design System (v1.1)](docs/NAFEES_MASTER_DESIGN_SYSTEM.md)
- [Design Tokens (v1.1)](docs/NAFEES_DESIGN_TOKENS.json)
- [Prototype Code Audit](docs/NAFEES_CODE_AUDIT.md)
- [Handoff Notes](docs/README_START_HERE.md)

## Architecture & Tech Stack (Phase 3 Foundation)

- **Framework:** Flutter + Dart
- **State Management:** Riverpod (`flutter_riverpod`)
- **Routing:** `go_router` (`StatefulShellRoute` for 5 primary tabs + standalone `/cycle` route)
- **Networking & Storage:** `dio`, `flutter_secure_storage`, `shared_preferences`
- **Localization:** `flutter_localizations` + `gen-l10n` (`lib/l10n/app_{uz,ru,en}.arb`)
- **Fonts:** Self-hosted `CormorantGaramond` & `Manrope` in `assets/fonts/`

## Running Locally

```bash
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
flutter run
```
