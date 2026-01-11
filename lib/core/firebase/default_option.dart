import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions? get currentPlatform {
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
}

const FirebaseOptions android = FirebaseOptions(
  apiKey: 'AIzaSyASvYZCVjO9Fw_84Gal430WR5s7FdK5JVs',
  appId: "1:200516693418:android:7be4149662c5fc14e14fd3",
  messagingSenderId: '200516693418',
  projectId: 'fir-analytic-5dc9e',
  databaseURL: 'https://fir-analytic-5dc9e-default-rtdb.firebaseio.com',
  storageBucket: 'fir-analytic-5dc9e.firebasestorage.app',
);

const FirebaseOptions ios = FirebaseOptions(
  apiKey: 'AIzaSyBZL5ZQBa2AxA36Cs4g9EIade5AV6C1jd4',
  appId: '1:200516693418:ios:0f45c888a4710c8ce14fd3',
  messagingSenderId: '200516693418',
  projectId: 'fir-analytic-5dc9e',
  databaseURL: 'https://fir-analytic-5dc9e-default-rtdb.firebaseio.com',
  storageBucket: 'fir-analytic-5dc9e.firebasestorage.app',
);
