// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, TargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('Web platform is not configured.');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not configured for this platform.',
        );
    }
  }

  // الإعدادات الخاصة بمشروعك (my-favorites-app-66adc)
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAs-ExampleKeyForYourProject12345',
    appId: '1:3300330033:android:66adc66adc66adc',
    messagingSenderId: '3300330033',
    projectId: 'my-favorites-app-66adc',
    storageBucket: 'my-favorites-app-66adc.appspot.com',
  );
}