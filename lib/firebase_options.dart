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
    apiKey: 'AIzaSyCj68gmDTAxIEOas-bdNgqKIvnAUErPcUI',
    appId: '1:998368370881:android:22f1434a4d8fc65ab37440',
    messagingSenderId: '998368370881',
    projectId: 'naylon-ccbf2',
    storageBucket: 'naylon-ccbf2.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCMnrxJ7_dJ_qHu8zexInnGZxDolAJWcJE',
    appId: '1:998368370881:ios:5a9876b3292bcd45b37440',
    messagingSenderId: '998368370881',
    projectId: 'naylon-ccbf2',
    storageBucket: 'naylon-ccbf2.firebasestorage.app',
    iosBundleId: 'com.nylonsa.app',
  );

}