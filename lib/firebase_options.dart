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
    apiKey: 'AIzaSyDj4y0pRpp_dDdVdeK_T5f5utcxsdLxIrw',
    appId: '1:1028906421204:web:3ab2f4e8d22e44cb49e441',
    messagingSenderId: '1028906421204',
    projectId: 'projectflutter-ec231',
    authDomain: 'projectflutter-ec231.firebaseapp.com',
    storageBucket: 'projectflutter-ec231.firebasestorage.app',
    measurementId: 'G-J16CMM1C00',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDXDHZOjOkfqFpeqS2_JP3cArlCz06bmak',
    appId: '1:1028906421204:android:1c9c4b3dda3d09a849e441',
    messagingSenderId: '1028906421204',
    projectId: 'projectflutter-ec231',
    storageBucket: 'projectflutter-ec231.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBvdZO2W3i0b4ID9WumQ8O8K3rrHXqhk94',
    appId: '1:1028906421204:ios:a706da5185a63b0649e441',
    messagingSenderId: '1028906421204',
    projectId: 'projectflutter-ec231',
    storageBucket: 'projectflutter-ec231.firebasestorage.app',
    iosBundleId: 'com.example.projectflutter',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBvdZO2W3i0b4ID9WumQ8O8K3rrHXqhk94',
    appId: '1:1028906421204:ios:a706da5185a63b0649e441',
    messagingSenderId: '1028906421204',
    projectId: 'projectflutter-ec231',
    storageBucket: 'projectflutter-ec231.firebasestorage.app',
    iosBundleId: 'com.example.projectflutter',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDj4y0pRpp_dDdVdeK_T5f5utcxsdLxIrw',
    appId: '1:1028906421204:web:aa112fa26ecd4d9849e441',
    messagingSenderId: '1028906421204',
    projectId: 'projectflutter-ec231',
    authDomain: 'projectflutter-ec231.firebaseapp.com',
    storageBucket: 'projectflutter-ec231.firebasestorage.app',
    measurementId: 'G-8FSWE3Z72V',
  );
}
