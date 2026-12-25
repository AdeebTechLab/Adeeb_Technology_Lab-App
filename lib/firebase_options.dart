import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyACCJPJuG5GBCaBQRaRLKi7NmNzexGZQXM',
    appId: '1:920057381681:android:8d3c7861e20efd220d2610',
    messagingSenderId: '920057381681',
    projectId: 'adeebtechnologylab-24241',
    storageBucket: 'adeebtechnologylab-24241.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_IOS_API_KEY',
    appId: 'YOUR_IOS_APP_ID',
    messagingSenderId: '920057381681',
    projectId: 'adeebtechnologylab-24241',
    storageBucket: 'adeebtechnologylab-24241.firebasestorage.app',
    iosBundleId: 'com.adeebtechlab.app',
  );
}
