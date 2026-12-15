# NAFEES — Content Experience Architecture (working draft)

**Status:** Product architecture draft, 2026-12-15. This document organizes the owner's direction and source intake; it does not approve medical claims, copyright reuse, new MVP scope, or finished UI. The Master Technical Specification v1.1 and Master Design System v1.1 remain authoritative where this draft is undecided.

## Product intent

NAFEES is a premium 18+ relationship and intimacy wellness app for Uzbekistan first, in Uzbek, Russian and English. The product should help an individual or consenting couple learn, communicate and choose small, optional experiences. It must feel like a useful daily mobile experience, not a PDF library. Books are research inputs, not ready-to-publish content or instructions to reproduce verbatim.

The owner specifically wants: everyday couple activities and games that users can compose privately, daily interesting position suggestions, relationship and household context, simple adult language, and a premium presentation suitable for broad promotion. These are product goals, not a claim that every source item belongs in the app.

## Experience map

| Surface | User value | Content format | Existing specification status |
|---|---|---|---|
| Home | A useful visit in under a minute | One short daily insight, contextual action, optional evening idea | Daily Insight and Quick Actions P0 |
| Discover | Voluntary exploration | Daily Spin, Mystery Cups, short activities, accept/skip | Spin, Cups, activity details P0; challenges and other formats P1 |
| Learn | Understand an idea and its limits | Short summary, plain-language explanation, optional quiz and linked activity, review/source details | Categories, articles, bookmarks and medical review metadata P0; quiz is a proposed addition |
| Couple | Talk and agree together | Shared question/activity, independent accept/decline, revocable dual consent | Invitation, connection, shared activities, dual consent P0 |
| Cycle Center | Private tracking and education | Logs, calendar, carefully worded educational notes | Core tracking/privacy P0; advanced insights P1 |
| Profile | Control experience and data | Language, theme, notification privacy, security, deletion | P0 |
| Private activity composer | Build a personal couple game from safe prompts, duration and boundaries | Private draft, preview, invitation, separate consent, skip/end | New proposal; requires product and privacy design before implementation |
| Position suggestion | Optional, non-graphic, comfort-focused education | Name, general context, comfort/accessibility notes, consent and stop cues; no performance promise | New proposal; scope and editorial policy need approval |

The bottom tabs remain Home, Discover, Learn, Couple, Profile. Cycle Center is reached from Home/Profile. A new top-level tab is not proposed.

## Content pipeline

1. **Register source:** source ID, original title, author/publisher when known, format, language, page count, rights/licensing status and duplicate relationship. Store the user's source files outside the public app bundle and repository unless rights and storage are explicitly decided.
2. **Extract ideas:** record page references and distinct ideas. Mark each as education, relationship communication, activity prompt, comfort/safety note, position suggestion, anecdote, advertisement or unsupported claim. Extraction does not imply endorsement.
3. **Review:** reject coercion, shame, stereotypes, pornographic presentation, unsafe physical instructions and guaranteed outcomes. Medical/physiological claims require qualified review and independent evidence. Do not present cycle predictions as contraception or diagnosis.
4. **Transform:** write original, short, plain-language UX copy in Uzbek; localize editorially into Russian and English. Avoid copying book text or illustrations. One idea may produce several linked formats, but no fixed 80/20 quota is assumed.
5. **Approve and publish:** draft → editorial review → medical review where needed → localization review → approved → scheduled/published → retired. Only approved content reaches users.
6. **Measure safely:** use aggregate interaction metrics; do not send cycle data, intimate answers, private drafts or consent history to ads/analytics.

### Minimum content record

Stable ID; type and category; source IDs and page references; rights status; locale-specific title/short/body/action; audience and sensitivity; duration; mode (individual/couple); accessibility and comfort notes; safety disclaimer where relevant; review status/version/reviewer/date; publish window; related Learn/activity IDs. Couple activities also require consent mode and a safe Skip/Stop path. Private user-created games are user data, separate from editorial content, with explicit sharing and deletion controls.

## Interaction rules

- Every activity is optional. Skip has no penalty or guilt framing; stop is always available.
- A shared intimate activity needs each partner's explicit, current consent. Acceptance cannot be inferred from connection, prior participation or silence. Withdrawal ends the shared activity.
- A user-created game begins as private. Sharing its title/content with a partner requires a deliberate action. Avoid exposing intimate text in push notifications, previews and lock screens.
- Notifications are neutral and opt-in. Sensitive details stay inside the app behind appropriate privacy controls.
- Do not prescribe a daily position for everybody. Suggestions must be optional, filterable for comfort and limitations, and never claim guaranteed pleasure or medical benefit.
- Light and Dark follow the existing separately tuned design tokens; glass is selective. Use restrained, non-explicit visuals.

## Source intake — first pass

These are attachment observations, not full editorial reviews. The existing repository's `docs/editorial/` contains drafts from SRC-001..SRC-003; do not count those drafts as medically approved or published.

| Intake ID | Attached source | Observed shape | Next action |
|---|---|---|---|
| SRC-001 | 27қадам.pdf | 10-page stepwise intimacy guide; includes guarantees and pressure language | Compare with existing drafts, retain only consensual, evidence-checked ideas |
| SRC-002 | Кортизол.pdf | 2-page stress routine with strong medical claims and potentially unsafe exercises | Recheck all claims and safety before any reuse |
| SRC-003 | Релиз.pdf | Existing editorial notes refer to a 22-page introductory guide; this attachment was unavailable on first read | Reopen and reconcile with existing source notes |
| SRC-004 | 110Поза_@champion_men.pdf | 77-page illustrated position catalog, five groups | Audit rights, duplicates, comfort and non-graphic representation; do not import images |
| SRC-005 | Илккеча.pdf | 5-page first-night guide with gendered/medical assertions | Independent medical and consent review; avoid universal scripts |
| SRC-006 | Чемпион ҳикояси-2.pdf | 57-page erotic narrative | Narrative is not evidence; extract only broad, non-explicit relationship themes if useful |
| SRC-007 | ЧемпионҲикояси-1.pdf | 18-page narrative with same opening as SRC-006 | Compare for overlap before counting as a separate source |
| SRC-008 | cosmostech3.pdf | 11-page technique guide promising outcomes | Review claims, comfort and consent; no guaranteed outcomes |
| SRC-009 | Msecrets.pdf | 29-page men's sexual education guide | Audit for useful education, evidence, stereotypes and duplicate content |
| SRC-010 | MsecretsЧемпион.pdf | 28-page guide sharing the opening with SRC-009 | Compare versions before extraction |

## Open product decisions

1. Does the user-created game composer belong in MVP P0 or a later release? Specify templates, allowed free text, sharing, deletion and moderation boundaries.
2. Are position suggestions in MVP? Define presentation, eligibility/comfort filters, source rights and review requirements.
3. Should challenges, Couple Cards and evening constructor move from P1 into P0? The current spec places these after MVP.
4. Set editorial/medical reviewers and evidence standard before publishing health claims.
5. Decide licensing or permission for each source, especially illustrations. No attachment is presumed licensed for redistribution.
6. Define content scheduling, repetition, personalization and notification opt-in without sensitive analytics.

## Current implementation boundary

The Flutter foundation and Home UI exist. Other screens are early presentations and the editorial JSON files are drafts. The prototype and repository do not establish a production content API, approved medical copy or a complete functional MVP. Implement one approved module at a time with user flow, states, privacy behavior, data contract, acceptance criteria and tests. Update this document and the Master Specification together when the owner approves a scope change.
