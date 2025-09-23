// File generated manually (normally by FlutterFire CLI).
// ignore_for_file: type=lint

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:nylon/core/utils/platform.dart'
    show isFirebaseEnabledOnThisPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions not configured for Web. Run FlutterFire CLI again.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        if (!isFirebaseEnabledOnThisPlatform) {
          throw UnsupportedError('Firebase disabled for macOS.');
        }
        return ios; // أو نسخة منفصلة للماك لو سجلت App ID جديد
      case TargetPlatform.windows:
      case TargetPlatform.linux:
        throw UnsupportedError(
            'DefaultFirebaseOptions not configured for this platform.');
      default:
        throw UnsupportedError('Unsupported platform.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAKvfsDJ9vvAL02qiViln1-g2NnAduLEMM',
    appId: '1:1088051047885:android:640ced6fda04665da2a884',
    messagingSenderId: '1088051047885',
    projectId: 'nylonsa-finial-project8-27',
    storageBucket: 'nylonsa-finial-project8-27.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAKvfsDJ9vvAL02qiViln1-g2NnAduLEMM',
    appId: '1:1088051047885:ios:7e613dc25d15d758a2a884',
    messagingSenderId: '1088051047885',
    projectId: 'nylonsa-finial-project8-27',
    storageBucket: 'nylonsa-finial-project8-27.firebasestorage.app',
    iosBundleId: 'com.nylonsa.app',
  );
}
