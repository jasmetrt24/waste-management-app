// File: lib/firebase_options.dart
// ignore_for_file: type=lint

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default FirebaseOptions for your Firebase apps
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web; // ✅ Return web options, do NOT throw
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;

      case TargetPlatform.windows:
        return windows;

      default:
        throw UnsupportedError(
          'This platform is not supported. Only Android, Windows, and Web are configured.',
        );
    }
  }

  // 🔹 Android Configuration
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCrPYsEm9pXt0Sruio6Wou9UC7uFFztzyo',
    appId: '1:734403653801:android:6282774e0fdf69fdd379b8',
    messagingSenderId: '734403653801',
    projectId: 'waste-management-rait',
    storageBucket: 'waste-management-rait.firebasestorage.app',
  );

  // 🔹 Windows Configuration
  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCrPYsEm9pXt0Sruio6Wou9UC7uFFztzyo',
    appId: '1:734403653801:web:f34bb65df49915f8d379b8',
    messagingSenderId: '734403653801',
    projectId: 'waste-management-rait',
    authDomain: 'waste-management-rait.firebaseapp.com',
    storageBucket: 'waste-management-rait.firebasestorage.app',
    measurementId: 'G-LRFQDP3PSZ',
  );

  // 🔹 Web Configuration
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCrPYsEm9pXt0Sruio6Wou9UC7uFFztzyo',
    appId: '1:734403653801:web:6282774e0fdf69fdd379b8',
    messagingSenderId: '734403653801',
    projectId: 'waste-management-rait',
    authDomain: 'waste-management-rait.firebaseapp.com',
    storageBucket: 'waste-management-rait.firebasestorage.app',
    measurementId: 'G-M67H4LX4H9',
  );
}
