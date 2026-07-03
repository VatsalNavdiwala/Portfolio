import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
      case TargetPlatform.iOS:
        throw UnsupportedError(
          'Only web is configured. Run: flutterfire configure',
        );
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAUKzlOnMW_YVUO8SPyxaezNZiVdN0mKKU',
    appId: '1:462578009397:web:a6418c828d5fa079e0387c',
    messagingSenderId: '462578009397',
    projectId: 'portfolio-vatsal-291ae',
    authDomain: 'portfolio-vatsal-291ae.firebaseapp.com',
    storageBucket: 'portfolio-vatsal-291ae.firebasestorage.app',
    measurementId: 'G-WJQLRF5YW0',
  );
}
