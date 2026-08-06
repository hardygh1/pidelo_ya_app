# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project state

This is a Flutter application currently at the unmodified `flutter create` template stage (default counter app in `lib/main.dart`, default `test/widget_test.dart`, no custom dependencies beyond `cupertino_icons`, not yet a git repository). There is no established architecture to document yet — update this file once real structure (state management, routing, data/backend layer, folder conventions) is introduced.

## Commands

- Install dependencies: `flutter pub get`
- Run the app: `flutter run` (add `-d <device_id>`; `flutter devices` lists targets — this repo has Android, iOS, Linux, macOS, Windows, and web scaffolding)
- Run all tests: `flutter test`
- Run a single test file: `flutter test test/widget_test.dart`
- Static analysis / lint: `flutter analyze`
- Format code: `dart format .`
- Build a release: `flutter build <apk|ios|windows|linux|macos|web>`

## Environment

- Dart SDK constraint: `^3.12.2` (see `pubspec.yaml`)
- Lints: `flutter_lints` via `analysis_options.yaml` (defaults, unmodified)
