import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Generated via `flutterfire configure`. Placeholder values leverage compile-time
/// environment variables so secrets never hit source control.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        return linux;
      default:
        return web;
    }
  }

  static final FirebaseOptions web = FirebaseOptions(
    apiKey: const String.fromEnvironment('FIREBASE_WEB_API_KEY', defaultValue: 'web-api-key'),
    appId: const String.fromEnvironment('FIREBASE_WEB_APP_ID', defaultValue: 'web-app-id'),
    messagingSenderId: const String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID', defaultValue: 'sender-id'),
    projectId: const String.fromEnvironment('FIREBASE_PROJECT_ID', defaultValue: 'shamba-ai'),
    authDomain: const String.fromEnvironment('FIREBASE_AUTH_DOMAIN', defaultValue: 'shamba-ai.firebaseapp.com'),
    storageBucket: const String.fromEnvironment('FIREBASE_STORAGE_BUCKET', defaultValue: 'shamba-ai.appspot.com'),
    measurementId: const String.fromEnvironment('FIREBASE_MEASUREMENT_ID', defaultValue: 'G-XXXXXXX'),
  );

  static final FirebaseOptions android = FirebaseOptions(
    apiKey: const String.fromEnvironment('FIREBASE_ANDROID_API_KEY', defaultValue: 'android-api-key'),
    appId: const String.fromEnvironment('FIREBASE_ANDROID_APP_ID', defaultValue: '1:123:web:abc'),
    messagingSenderId: const String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID', defaultValue: 'sender-id'),
    projectId: const String.fromEnvironment('FIREBASE_PROJECT_ID', defaultValue: 'shamba-ai'),
    storageBucket: const String.fromEnvironment('FIREBASE_STORAGE_BUCKET', defaultValue: 'shamba-ai.appspot.com'),
  );

  static final FirebaseOptions ios = FirebaseOptions(
    apiKey: const String.fromEnvironment('FIREBASE_IOS_API_KEY', defaultValue: 'ios-api-key'),
    appId: const String.fromEnvironment('FIREBASE_IOS_APP_ID', defaultValue: '1:123:ios:abc'),
    messagingSenderId: const String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID', defaultValue: 'sender-id'),
    projectId: const String.fromEnvironment('FIREBASE_PROJECT_ID', defaultValue: 'shamba-ai'),
    storageBucket: const String.fromEnvironment('FIREBASE_STORAGE_BUCKET', defaultValue: 'shamba-ai.appspot.com'),
    iosClientId: const String.fromEnvironment('FIREBASE_IOS_CLIENT_ID', defaultValue: 'ios-client-id'),
    iosBundleId: const String.fromEnvironment('FIREBASE_BUNDLE_ID', defaultValue: 'com.shambaai.app'),
  );

  static final FirebaseOptions macos = FirebaseOptions(
    apiKey: const String.fromEnvironment('FIREBASE_MAC_API_KEY', defaultValue: 'mac-api-key'),
    appId: const String.fromEnvironment('FIREBASE_MAC_APP_ID', defaultValue: '1:123:mac:abc'),
    messagingSenderId: const String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID', defaultValue: 'sender-id'),
    projectId: const String.fromEnvironment('FIREBASE_PROJECT_ID', defaultValue: 'shamba-ai'),
    storageBucket: const String.fromEnvironment('FIREBASE_STORAGE_BUCKET', defaultValue: 'shamba-ai.appspot.com'),
    iosClientId: const String.fromEnvironment('FIREBASE_IOS_CLIENT_ID', defaultValue: 'ios-client-id'),
    iosBundleId: const String.fromEnvironment('FIREBASE_BUNDLE_ID', defaultValue: 'com.shambaai.app'),
  );

  static final FirebaseOptions windows = FirebaseOptions(
    apiKey: const String.fromEnvironment('FIREBASE_WINDOWS_API_KEY', defaultValue: 'windows-api-key'),
    appId: const String.fromEnvironment('FIREBASE_WINDOWS_APP_ID', defaultValue: '1:123:win:abc'),
    messagingSenderId: const String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID', defaultValue: 'sender-id'),
    projectId: const String.fromEnvironment('FIREBASE_PROJECT_ID', defaultValue: 'shamba-ai'),
    storageBucket: const String.fromEnvironment('FIREBASE_STORAGE_BUCKET', defaultValue: 'shamba-ai.appspot.com'),
  );

  static final FirebaseOptions linux = FirebaseOptions(
    apiKey: const String.fromEnvironment('FIREBASE_LINUX_API_KEY', defaultValue: 'linux-api-key'),
    appId: const String.fromEnvironment('FIREBASE_LINUX_APP_ID', defaultValue: '1:123:linux:abc'),
    messagingSenderId: const String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID', defaultValue: 'sender-id'),
    projectId: const String.fromEnvironment('FIREBASE_PROJECT_ID', defaultValue: 'shamba-ai'),
    storageBucket: const String.fromEnvironment('FIREBASE_STORAGE_BUCKET', defaultValue: 'shamba-ai.appspot.com'),
  );
}
