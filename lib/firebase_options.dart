// This placeholder keeps the project structurally complete before Firebase is
// connected. Run `flutterfire configure` from the project root. FlutterFire
// will replace this file with the real platform-specific Firebase options.

import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    throw UnsupportedError(
      'Firebase has not been configured. Run "flutterfire configure" in the '
      'project directory, then rebuild the application.',
    );
  }
}
