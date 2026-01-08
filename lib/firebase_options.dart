import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Configuration Firebase pour SmartFruit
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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDBswKZlemklmxWQWaMO1AqBMDXr6WfYFQ',
    appId: '1:387898373910:android:d467040138ee3edd704237',
    messagingSenderId: '387898373910',
    projectId: 'smartfruitapp-c943f',
    storageBucket: 'smartfruitapp-c943f.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDBswKZlemklmxWQWaMO1AqBMDXr6WfYFQ',
    appId: '1:387898373910:android:d467040138ee3edd704237',
    messagingSenderId: '387898373910',
    projectId: 'smartfruitapp-c943f',
    storageBucket: 'smartfruitapp-c943f.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDBswKZlemklmxWQWaMO1AqBMDXr6WfYFQ',
    appId: '1:387898373910:android:d467040138ee3edd704237',
    messagingSenderId: '387898373910',
    projectId: 'smartfruitapp-c943f',
    storageBucket: 'smartfruitapp-c943f.firebasestorage.app',
    iosBundleId: 'com.example.smartfruitApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDBswKZlemklmxWQWaMO1AqBMDXr6WfYFQ',
    appId: '1:387898373910:android:d467040138ee3edd704237',
    messagingSenderId: '387898373910',
    projectId: 'smartfruitapp-c943f',
    storageBucket: 'smartfruitapp-c943f.firebasestorage.app',
    iosBundleId: 'com.example.smartfruitApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDBswKZlemklmxWQWaMO1AqBMDXr6WfYFQ',
    appId: '1:387898373910:android:d467040138ee3edd704237',
    messagingSenderId: '387898373910',
    projectId: 'smartfruitapp-c943f',
    storageBucket: 'smartfruitapp-c943f.firebasestorage.app',
  );
}

