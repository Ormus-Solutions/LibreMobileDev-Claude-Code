# Flutter Development

> Flutter 3.x expertise — widgets, state management, platform channels, build modes, deployment. The patterns that survive the gap from tutorial to production.

## Contents
- **Agent**: `flutter-engineer` — senior Flutter developer
- **Command**: `/flutter` — widget design, state mgmt, platform integration
- **Skill**: pattern library for widget trees, state, platform channels, performance

## Install

```
/plugin install flutter-development --marketplace Ormus-Solutions/LibreMobileDev-Claude-Code
```

From a terminal: `claude plugin install flutter-development --marketplace Ormus-Solutions/LibreMobileDev-Claude-Code`. This one-step form needs Claude Code 2.1.275 or later; on an older version add the marketplace first, as the [root README](../../README.md#quick-start) shows.

## Key capabilities

- **Widget design**: composition over inheritance, stateless vs stateful, const everywhere, key usage
- **State management**: Riverpod (preferred 2026), BLoC, Provider, GetX — when each fits
- **Platform channels**: MethodChannel, EventChannel, BinaryMessenger; pigeon for type-safe codegen
- **Build modes**: debug vs profile vs release; obfuscation; split-debug-info; size optimization
- **Performance**: 60fps target, jank detection, Skia profiling, isolates for heavy work
- **Testing**: widget tests, golden tests, integration tests, contract tests for platform channels
- **Native integration**: Swift/Kotlin plugin authoring, FFI for native libs
- **Deployment**: signing, store builds, code-push (Shorebird), CI/CD

## Compatibility

Flutter 3.16+, Dart 3.x, all major platforms (iOS, Android, web, macOS, Windows, Linux). Older versions noted where APIs differ.
