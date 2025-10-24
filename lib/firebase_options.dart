import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBCARQcMqeOHAF8GKAG6MOnuJNG-rgW_o8',
    appId: '1:841983014149:android:5452e289f4e9cf15ae336c',
    messagingSenderId: '841983014149',
    projectId: 'asetdaop3-2ec65',
    authDomain: 'asetdaop3-2ec65.firebaseapp.com',
    storageBucket: 'asetdaop3-2ec65.firebasestorage.app',
    measurementId: 'WEB_MEASUREMENT_ID',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'ANDROID_API_KEY',
    appId: 'ANDROID_APP_ID',
    messagingSenderId: 'ANDROID_MESSAGING_SENDER_ID',
    projectId: 'ANDROID_PROJECT_ID',
    storageBucket: 'ANDROID_STORAGE_BUCKET',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'IOS_API_KEY',
    appId: 'IOS_APP_ID',
    messagingSenderId: 'IOS_MESSAGING_SENDER_ID',
    projectId: 'IOS_PROJECT_ID',
    storageBucket: 'IOS_STORAGE_BUCKET',
    iosBundleId: 'IOS_BUNDLE_ID',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'MACOS_API_KEY',
    appId: 'MACOS_APP_ID',
    messagingSenderId: 'MACOS_MESSAGING_SENDER_ID',
    projectId: 'MACOS_PROJECT_ID',
    storageBucket: 'MACOS_STORAGE_BUCKET',
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: 'LINUX_API_KEY',
    appId: 'LINUX_APP_ID',
    messagingSenderId: 'LINUX_MESSAGING_SENDER_ID',
    projectId: 'LINUX_PROJECT_ID',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'WINDOWS_API_KEY',
    appId: 'WINDOWS_APP_ID',
    messagingSenderId: 'WINDOWS_MESSAGING_SENDER_ID',
    projectId: 'WINDOWS_PROJECT_ID',
  );

  static const FirebaseOptions fuchsia = FirebaseOptions(
    apiKey: 'FUCHSIA_API_KEY',
    appId: 'FUCHSIA_APP_ID',
    messagingSenderId: 'FUCHSIA_MESSAGING_SENDER_ID',
    projectId: 'FUCHSIA_PROJECT_ID',
  );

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
      case TargetPlatform.linux:
        return linux;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.fuchsia:
        return fuchsia;
    }
  }
}