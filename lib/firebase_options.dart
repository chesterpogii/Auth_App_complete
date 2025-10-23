import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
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

  static final FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBRVw0okKKjW3UZ0bvbWSZSS7LJC4C991g',
    appId: '1:443790227143:web:67dd26800a9891ac06b0e2',
    messagingSenderId: '443790227143',
    projectId: 'flutter-auth-app-5a5c8',
    authDomain: 'flutter-auth-app-5a5c8.firebaseapp.com',
    storageBucket: 'flutter-auth-app-5a5c8.firebasestorage.app',
    measurementId: 'G-W9NC336DWF',
  );

  static final FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDmGr6SIxi-jOVB5R7icNcHw14pCEaDefY',
    appId: '1:443790227143:android:b6027614921b632f06b0e2',
    messagingSenderId: '443790227143',
    projectId: 'flutter-auth-app-5a5c8',
    storageBucket: 'flutter-auth-app-5a5c8.firebasestorage.app',
  );

  static final FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBmy4rJIZjxxQuPKx-a7LOw-Iroq-kyNKU',
    appId: '1:443790227143:ios:ec5802e55a0cefdb06b0e2',
    messagingSenderId: '443790227143',
    projectId: 'flutter-auth-app-5a5c8',
    storageBucket: 'flutter-auth-app-5a5c8.firebasestorage.app',
    iosBundleId: 'com.example.flutterAuthApp',
  );

}