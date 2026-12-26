import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
      apiKey: 'PASTE_YOUR_API_KEY_HERE',
      appId: '1:1004934040773:android:PASTE_YOUR_APP_ID_HERE',
      messagingSenderId: '1004934040773',
      projectId: 'yaro-ki-mahfil',
      storageBucket: 'yaro-ki-mahfil.firebasestorage.app',
    );
  }
}