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
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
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
    apiKey: 'AIzaSyBlrRbYPRdLHE-hw4dvWiqJG7S35Rr8icg',
    appId: '1:94595859096:web:YOUR_WEB_APP_ID',
    messagingSenderId: '94595859096',
    projectId: 'alevi-f7d60',
    authDomain: 'alevi-f7d60.firebaseapp.com',
    storageBucket: 'alevi-f7d60.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBlrRbYPRdLHE-hw4dvWiqJG7S35Rr8icg',
    appId: '1:94595859096:android:4c8f5f800c51fd653986ed',
    messagingSenderId: '94595859096',
    projectId: 'alevi-f7d60',
    storageBucket: 'alevi-f7d60.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCdYZdY7qZxDfCPL8Qei7g9puK0XPY6ql4',
    appId: '1:94595859096:ios:024bb98a0bb3b2083986ed',
    messagingSenderId: '94595859096',
    projectId: 'alevi-f7d60',
    storageBucket: 'alevi-f7d60.firebasestorage.app',
    iosBundleId: 'com.alevi.alevi',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyBlrRbYPRdLHE-hw4dvWiqJG7S35Rr8icg',
    appId: '1:94595859096:web:YOUR_WINDOWS_APP_ID',
    messagingSenderId: '94595859096',
    projectId: 'alevi-f7d60',
    authDomain: 'alevi-f7d60.firebaseapp.com',
    storageBucket: 'alevi-f7d60.firebasestorage.app',
  );
}

