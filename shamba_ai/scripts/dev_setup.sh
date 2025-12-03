#!/usr/bin/env bash
set -euo pipefail

if ! command -v flutter >/dev/null 2>&1; then
  echo "Flutter SDK not found in PATH. Please install Flutter 3.24+ before running this script." >&2
  exit 1
fi

echo "Running flutter pub get"
flutter pub get

echo "Generating localization + freezed classes"
flutter pub run build_runner build --delete-conflicting-outputs

echo "Formatting Dart files"
flutter format lib test

echo "All set!"
