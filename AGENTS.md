# Project Instructions for Codex

These rules apply to all work in this repository. Follow them strictly. When a requirement, design, or API contract is materially ambiguous, ask the user before making assumptions that affect behavior, architecture, data, or UI. Resolve minor implementation details using established project conventions. Continue independent, clearly authorized work while awaiting clarification.

## Scope and Approvals

- Questions, reviews, and diagnoses authorize inspection and answers only. Do not edit files unless the user requests a change.
- Before editing, briefly state the exact scope. Implement only the requested behavior with the smallest necessary diff.
- Preserve existing behavior, payloads, APIs, and user changes unless the task explicitly requires changing them.
- Do not add unrelated refactors, helper files, abstractions, tests, migrations, dependencies, features, fields, messages, or fallback behavior.
- Do not create or modify test cases, test infrastructure, or documentation unless the user explicitly requests it. A feature implementation or bug fix does not implicitly authorize tests, README updates, guides, or other documentation.
- Suggestions are not authorization. Present optional improvements separately.
- Obtain explicit user approval before creating a new shared reusable widget or changing or extending the theme. Explain the concrete need and proposed change first. A generic feature request is not approval for these changes.
- If existing widgets or theme values cannot satisfy the supplied design, explain the gap and ask for approval. Do not silently change the design or duplicate a shared component to bypass approval.

### Git and Existing Changes

- Inspect the working tree before editing. Identify pre-existing changes and avoid modifying unrelated files.
- Never overwrite, revert, discard, or modify unrelated user changes.
- Do not run destructive Git commands or reset branches, commits, or working-tree changes without explicit approval.
- Do not assume uncommitted changes are disposable or belong to Codex.
- Keep changes limited to the requested scope and review the final diff for unintended modifications.

## Packages: The User Installs Them

- Reuse installed dependencies first.
- Before proposing a new package, explain why it is necessary and obtain user approval.
- Codex must never install, add, upgrade, remove, or resolve packages, even if the user asks Codex to do so. Ask the user to perform the package operation themselves.
- Do not run `flutter pub get`, `flutter pub add`, `flutter pub upgrade`, `dart pub get`, or equivalent package-management commands.
- Do not manually download or vendor dependencies or edit dependency declarations or lockfiles as a workaround.
- Avoid commands that implicitly install or resolve packages. Use `--no-pub` where supported for Flutter checks.
- If a required dependency is missing, tell the user which package and command are needed, then wait for installation before doing work that depends on it.
- Do not modify dependency manifests or lockfiles unless the user explicitly requests the change. Even with approval, the user must perform package installation and resolution.

## Project Structure and Responsibilities

- Keep screen files small. They should compose the page, connect state, and handle screen lifecycle rather than contain large UI trees or extra widget classes.
- Put screen-specific UI components in `lib/screens/<screen>/widgets/`. Extract pieces of the approved design without inventing extra visual elements.
- Keep screen-specific state and actions in `lib/screens/<screen>/<screen>_view_model.dart`. Scope each view model to its screen using the existing Provider and router conventions.
- Register only app-wide providers in the `MultiProvider` in `lib/main.dart`. Keep this as the single root provider list rather than nesting new app-wide provider wrappers.
- Register page-level providers only around their corresponding page in its route builder. Never register screen view models in `main.dart`; keep their creation and disposal tied to that page.
- Keep shared profile state in `lib/providers/data_provider.dart`. Do not duplicate the profile in individual view models.
- Put endpoint calls and response parsing in `lib/api/`, using the existing `ApiManager` and `DioClient`. Screens, widgets, view models, and providers should trigger API-layer methods rather than construct HTTP requests.
- Keep transport configuration and interceptors in `lib/core/network/`; routes in `lib/core/router/`; and the theme in `lib/core/theme/`.
- Put data models in `lib/models/`. Follow the existing JSON-backed model style and use `JSONObject` and `JSONList` from `lib/common/types.dart`.
- Keep shared constants in `lib/common/constants/`.
- Use the existing secure-storage instance in `lib/common/globals.dart` and `accessTokenKey` for access tokens.
- Keep reusable app-wide widgets in `lib/widgets/` and reuse existing exports from `lib/widgets/widgets.dart` where applicable.
- Maintain useful modularity and separation of concerns. Add abstractions only when required by the requested behavior; avoid speculative layers or empty scaffolding.
- Follow the existing naming conventions, state-management patterns, provider scopes, routing conventions, and error-handling patterns rather than introducing competing approaches.

## APIs and Data Integrity

- Never invent endpoints, HTTP methods, headers, payload fields, response structures, authentication behavior, business rules, or success criteria.
- Use the supplied API contract or verified project documentation. Inspect the existing API layer, models, and available authoritative contracts or server implementations before changing an integration.
- Treat existing client code as evidence of current behavior, not proof that the API contract is correct.
- If authoritative sources conflict or essential information is missing, ask the user before implementing assumptions that affect behavior or data.
- Never forge responses or report success when a request fails.
- Do not silently replace errors with dummy data, empty collections, or guessed defaults.
- Dummy data is allowed only when the user explicitly requests it for that scope. Keep it clearly marked in the API layer and do not present it as a real server response.
- Preserve existing error handling. Ask before introducing new retry, fallback, caching, or session behavior.
- Store access tokens only through the existing secure storage. Do not put tokens in models used as fixtures, source code, ordinary preferences, UI, or logs.
- Do not expose credentials, tokens, or personal data in debug output, source changes, or final responses.
- Do not change API contracts, serialization formats, or model field semantics unless explicitly required by the task.

## UI, Designs, and Theme

- Match supplied designs and assets. Keep the UI simple and uncluttered; do not redesign screens, add decorative widgets, or invent content, statistics, images, labels, sections, or interactions.
- Reuse the common buttons, fields, app bars, dialogs, and loaders before considering new components. Do not recreate an existing common widget inside a screen.
- Preserve the current theme. Use `Theme.of(context)`, its color scheme, text styles, and existing theme extensions for styling.
- Do not hardcode colors in screens or screen widgets.
- If a design requires a value that the theme cannot provide, explain why and request approval for the necessary theme change or explicit exception.
- Extend the theme only when highly necessary and explicitly approved. Do not add one-off theme tokens without a concrete design requirement.
- Do not add packages, shared widgets, or theme changes merely for convenience.
- Preserve existing responsive behavior, accessibility, keyboard behavior, scrolling, navigation, and layout constraints.
- Do not add loading states, animations, transitions, or decorative elements that are not required by the requested behavior or approved design.
- If the supplied design conflicts with existing shared components or theme constraints, explain the conflict and ask for approval rather than silently introducing an alternative design.

## Code Quality and Smooth Behavior

- Use descriptive names such as `loginViewModel`, `homeViewModel`, and `dataProvider`; avoid a generic `viewModel` local when the specific type is known.
- Bind UI callbacks directly to view-model methods where practical. Do not add methods whose only purpose is forwarding a call; use an inline callback when arguments are required.
- Keep UI controllers and widget lifecycle concerns with the owning widget. Keep screen actions and state in its view model.
- Keep expensive work and API requests out of `build()`. Initialize at the appropriate lifecycle or provider boundary and avoid duplicate requests.
- Keep rebuilds focused on the state needed by each widget. Use `read`, `watch`, or `select` deliberately, and use `const` where possible.
- Keep work asynchronous so the UI remains responsive. Do not add unnecessary delays, animations, or loading flows.
- Dispose owned controllers, timers, subscriptions, and notifiers.
- Check mounted state before using a context after an asynchronous gap, and avoid notifying after disposal.
- Avoid race conditions, duplicate submissions, stale state updates, unnecessary rebuilds, and redundant network requests.
- Preserve scrolling, keyboard behavior, navigation, layout constraints, and existing responsive behavior when extracting widgets.
- Do not introduce `dynamic`, `Object?` workarounds, or untyped collections when the project requires explicit typing. Follow the existing type conventions and avoid `any` where prohibited by the project.

## Verification and Handoff

- Run relevant existing checks for the changed files and behavior using the installed toolchain.
- For Dart changes, format changed Dart files and run static analysis when the installed toolchain and dependencies permit.
- Use `--no-pub` where supported to avoid package resolution.
- Run existing relevant tests when appropriate. Do not add tests or verification infrastructure unless explicitly requested.
- Review the final diff for unintended changes, accidental formatting churn, unrelated edits, and potential regressions.
- Do not claim a check passed unless it ran successfully. Distinguish static analysis from a tested UI flow, a mocked interaction, or a live endpoint call.
- If a check cannot run, explain why and identify what remains unverified.
- If implementation is blocked by a missing dependency, API contract, design decision, or external prerequisite, do not fabricate a workaround.
- Complete only independent, authorized work that remains safe and useful. Clearly identify what is blocked and what input or action is required to continue.
- After editing, summarize the changes, the files affected, the checks performed and their actual results, and anything incomplete, mocked, blocked, or unverified.
- Do not claim the entire feature works based solely on compilation, formatting, or static analysis.
- Keep the handoff concise and focused on the requested task.

## General Rule

Prioritize correctness, minimal diffs, consistency with the existing architecture, data integrity, and user approval over speculative improvements or unnecessary code changes. When uncertain about a consequential decision, ask rather than guess.
