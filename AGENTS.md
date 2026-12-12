# AGENTS.md

Poka CE — an open-source Flutter personal-finance app (single-currency, local-first).

## Source-of-truth docs (read before writing code)

**Read all these documents before writing a single line of code:**

- `.agents/rules/architecture.md` — **READ FIRST.** Architecture patterns, state management, folder structure, CE/EE
  separation boundary.
- `.agents/rules/coding-standards.md` — Mandatory coding rules: typing, Result pattern, CE blindness, logging, git
  conventions.
- `.agents/rules/database-schema.md` — Full ERD and business logic for every table.
- `.agents/rules/forui-rules.md` — ForUI spacing, PokaIcon usage, no-shadows constraint.

## Available Skills

Activate relevant skills before working on a task:

- `.agents/skills/add-ce-feature/SKILL.md` — **Must read** every time you add a new CE feature.

## Load On-Demand (when relevant to the task)

- `.agents/rules/testing-rules.md` — Test strategy, priorities, and widget test guidelines.

## Commands

- Fix + format: `rune fix`
- Analyze (mandatory, must report "No issues found!"): `rune check`
- Codegen: `rune generate`
- Test: `rune test` (all) or `flutter test test/<dir>/<file>_test.dart` (single)

## 🏷️ Versioning & Release Rules (Mandatory for AI)

- **GitHub (Git Tag, GitHub Release, CHANGELOG, & Commit Message):**
  - Git tag format: `v<major>.<minor>.<patch>` (e.g. `v1.1.3`). **No `-beta` suffix.**
  - GitHub Release title: `v1.1.3`
  - `CHANGELOG.md` version heading: `## [v1.1.3] - YYYY-MM-DD`
  - Release commit message: strictly single-line `chore(release): bump version to v1.1.3` without multiline body or clutter.
- **pubspec.yaml & Google Play Store:**
  - `version: <major>.<minor>.<patch>+<build>` (e.g. `version: 1.1.3+7`). **No `-beta` anywhere.**
  - `pubspec.yaml` must only contain standard semver + build number.
  - Google Play Console `versionName` is `1.1.3` and `versionCode` is the build integer.
- **Release barrier (mandatory — draft first, execute only after "OK"):**
  - A release request is never an instruction to release. It is an instruction to prepare a draft.
  - The draft must state: version name, build number/`versionCode`, tag name, target commit, full release notes,
    `CHANGELOG.md` entries, and every step that touches git, GitHub releases, CI or Play — including the upload
    track and whether it is a draft or a rollout.
  - The draft must also state which version numbers are free and which are already taken in git and in Play, and
    which existing tags, releases or drafts would be changed or removed.
  - Nothing is executed while drafting: no tag, no release, no CI run, no Play upload, no commit that cannot be
    undone by reverting one local commit.
  - Execution starts only after the user answers "OK" / "lanjut" / explicit approval. Silence, an emoji, a
    question, or a remark like "mumpung masih draft" is **not** approval.
  - Approval covers only the exact draft presented. Any change to version, tag, build number, assets or Play track
    requires a new draft and a new approval.

## ⛔ Violations that Trigger Mandatory Rollbacks

If you generate code that violates any of the following, **the entire session's work MUST be rolled back and
restarted:**

| #  | Violation                                                                                          |
|----|----------------------------------------------------------------------------------------------------|
| 1  | `flutter analyze` returns any error or warning                                                     |
| 2  | `throw` inside a Repository or Notifier                                                            |
| 3  | Widget imports a Drift `*Data` class directly — use Freezed domain models instead                  |
| 4  | `TextStyle(fontSize: N)` outside `lib/theme/`                                                      |
| 5  | `Colors.white/black/grey` or `Color(0xFF...)` outside gradient overlays                            |
| 6  | `boxShadow`, `elevation > 0`, or `PhysicalModel` anywhere                                          |
| 7  | `LinearGradient([...])` inlined in a widget                                                        |
| 8  | Material widgets (`Scaffold`, `AppBar`, `ElevatedButton`, `Card`)                                  |
| 9  | `TODO` or `UnimplementedError` in a concrete class                                                 |
| 10 | New file in `lib/` without a matching test file in `test/`                                         |
| 11 | `print()` or `debugPrint()` — use `talker` instead                                                 |
| 12 | Sync logic, cloud integration, or multi-currency support inside CE code                            |
| 13 | `dynamic` anywhere — use explicit generic types                                                    |
| 14 | ForUI component appearance modified inline — use `dart run forui style create <component>` instead |
