# SHAMBA AI Mobile

SHAMBA AI is a multilingual (English, Swahili, Kikuyu) Flutter application designed for smallholder farmers. The starter project ships with Firebase, Riverpod, offline-ready storage, Mapbox maps, and platform scaffolding optimized for the Firebase free tier.

## Project Structure
```
shamba_ai/
├── android/                  # Android Gradle project with Firebase, Mapbox, FCM
├── assets/                   # Images, icons, localized content, mock data
├── firebase/                 # Firestore / Storage security rules
├── ios/                      # iOS Runner project with Firebase configuration stubs
├── lib/                      # Flutter source (feature-first layout + Riverpod)
├── scripts/                  # Utility scripts (formatting, codegen, tests)
├── test/                     # Widget/unit tests
├── web/                      # Web entry point + FCM service worker
├── pubspec.yaml
└── README.md
```

> **Platform note:** The `android/` and `ios/` folders include opinionated configuration files plus placeholders where Flutter would normally generate machine files (for example, `Runner.xcodeproj/project.pbxproj`). Once you have the Flutter SDK installed you can run `flutter create .` from the repository root to regenerate platform artifacts without overwriting the customized files.

## Firebase Setup
1. Create a Firebase project and enable Authentication, Firestore, Storage, Messaging, and Analytics.
2. Create **Web**, **Android**, **iOS**, **macOS**, **Windows**, and **Linux** apps. Keep the IDs consistent with `com.shambaai.app`.
3. Download `google-services.json` and `GoogleService-Info.plist` and place them in `android/app/` and `ios/Runner/` respectively. Keep the example templates committed for reference.
4. Update the secret placeholders in `lib/config/firebase/firebase_options.dart` using `String.fromEnvironment` or CI-injected environment variables.
5. Deploy the rules in `firebase/`:
   ```bash
   firebase deploy --only firestore:rules,storage:rules
   ```

## Local Development
```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run --flavor dev -t lib/main.dart
```

- Copy `.env.sample` to `.env` if you prefer loading secrets via `flutter_dotenv` (optional).
- Use the helper script to format code and regenerate localization stubs:
  ```bash
  ./scripts/dev_setup.sh
  ```

## Free Tier Considerations
- Firestore and Storage rules throttle writes per user and leverage TTL (time-to-live) metadata so cold data can be archived or deleted by Cloud Functions.
- Push notifications default to topic-based messaging to avoid quota spikes.
- Mapbox loads vector tiles lazily and only after the user opts in to precision mapping.

## Localization
Localized strings live in `assets/translations/*.json`. Swahili (`sw`), English (`en`), and Kikuyu (`ki`) are supported out of the box via `AppLocalizations`. Extend the map to add more languages.

## CI/CD Hooks
The repository expects:
- `flutter analyze` and `flutter test` to pass.
- Firebase rules linted via `firebase emulators:exec --project demo-shamba tests/rules.test.js` (sample).

## Troubleshooting
| Issue | Fix |
|-------|-----|
| Missing Firebase credentials | Ensure `firebase_options.dart` is populated via `flutterfire configure` or env vars |
| Mapbox map not loading | Set `MAPBOX_ACCESS_TOKEN` at build-time (see `lib/core/constants/env.dart`) |
| Push notifications failing on iOS | Upload APNs key in Firebase console and enable background modes |

Happy building! 🌱
