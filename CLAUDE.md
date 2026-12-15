# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A Flutter (Android + iOS only) app for the WHALE ERP pickup order customer app (픽업오더 고객 앱). The plan lives in the spec store project 「WHALE ERP PICKUP」 (PRD, requirements, features, specs, policies); screen publishing is in `nalpari/whale-erp-pickup-app-pub` (Next.js). Whether this app becomes a native app or a WebView shell like `whale-erp-staff-mobile-app` is not decided yet (PRD risk 「앱 형태」), so only the base setup is in place.

Base settings copied from `whale-erp-staff-mobile-app` (2026-12-15):

- Bundle ID / package `kr.co.whaleerp.pickup` and display name 「웨일ERP 픽업」 are **provisional, local only**. Do not register them with Apple, Firebase or Play until they are decided; both are hard to change after registration.
- iPhone only (`TARGETED_DEVICE_FAMILY = "1"`), portrait only, iOS 15.4+, Android 7 (API 24)+ (`minSdk = 24` pinned so a Flutter default change does not move it).
- Release signing: `android/key.properties` (never committed, format in `android/key.properties.example`) signs release builds; without it release falls back to debug keys and the always-run `warnDebugSignedRelease` task warns.

## Commands

```bash
flutter pub get
flutter analyze
flutter test
flutter run
flutter build apk --release      # signed with android/key.properties if present, else debug keys (warns)
flutter build ios --simulator    # needs full Xcode + CocoaPods
```

## Worktrees and branches

Create worktrees with Orca, not Claude Code's `EnterWorktree`. Same naming as the other WHALEERP repos: one lowercase English Pokémon name used for both the worktree and the branch, or `WHALEERP-<number>-<short-description>` when the work is tied to a Plane issue. Pick a name that is not already a branch (`git branch -a`).

```bash
orca worktree create --repo path:<this repo's main checkout> --name togepi --branch togepi --no-parent --json
```

## Plan tracking (every commit)

Any commit that touches `lib/`, `android/`, `ios/`, `assets/` or `pubspec.yaml` must include an updated `docs/progress.md` (status table, "다음에 할 일", one line in "분석 기록"). `.githooks/pre-commit` enforces this; enable it once per clone with `git config core.hooksPath .githooks` (check for existing hooks first; see `docs/README.md`). Skip only this check with `SKIP_PROGRESS_CHECK=1 git commit ...`, never `--no-verify`.

## Reviews

`.github/workflows/pr-agent.yml` runs pr-agent on every pull request (Korean review) and posts the result to Buzz, the same as the other WHALEERP repos. It needs the repository secrets `OPENROUTER_KEY` and `BUZZ_PRIVATE_KEY`.
