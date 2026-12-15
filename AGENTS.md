# NAFEES project instructions

Read these repository files at the start of each new task, in this order:
1. docs/PROJECT_STATE.md
2. docs/NAFEES_MASTER_TECHNICAL_SPECIFICATION.md (relevant sections; include §23, §29 and §30 for scope decisions)
3. docs/CONTENT_EXPERIENCE_ARCHITECTURE.md
4. docs/UX_USER_FLOWS.md
5. docs/NAFEES_MASTER_DESIGN_SYSTEM.md and docs/NAFEES_DESIGN_TOKENS.json when working on UI
6. docs/editorial/README.md and docs/editorial/SOURCE_REVIEW.md when working on content.

Keep approved requirements, proposals, code that actually exists and unresolved decisions distinct. A document being committed does not approve its proposed features. Product changes conflicting with the Master Specification must be shown to the owner before implementation. Do not silently promote P1 features to P0.

The owner wants source study first, then navigation and screen/button/user-flow design, then reviewed wireframes/UI, then code. The current task is UX review, not feature implementation. Do not request approval again for routine work the owner already authorized.

Flutter + Dart, Riverpod, GoRouter and the existing feature structure are the current code baseline. Preserve the design tokens and UZ/RU/EN editorial consistency. Existing Home and demo screens are not evidence of a complete MVP or working backend.

Books are research inputs. Keep source IDs/page references and an honest coverage ledger. Do not claim visual review when only extracted text was read, or medical approval when only an AI review occurred. Avoid copying entire books/images into this public repo. Editorial drafts must not appear as published production content.

Keep private games and intimate answers separate from public editorial content. Consent is explicit, specific and revocable; connection, old consent or silence does not authorize an activity. Skip/end paths have no penalty. Cycle data stays private and is not sent to ads/analytics.

At each meaningful checkpoint update docs/PROJECT_STATE.md with changes, actual validation, pending decisions and the next step. Record user approvals with their date and scope; never invent them. Future agents must use these files rather than relying on chat memory. Verify the current branch, HEAD and local/remote differences before edits; do not overwrite another chat's work or falsely claim a local checkout was synced.
