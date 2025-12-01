// ignore_for_file: constant_identifier_names

import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
      apiKey: "API_KEY_AQUI",
      appId: "APP_ID_AQUI",
      messagingSenderId: "SENDER_ID_AQUI",
      projectId: "PROJECT_ID_AQUI",
      storageBucket: "STORAGE_BUCKET_AQUI",
    );
  }
}
