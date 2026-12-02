import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/app_user.dart';

abstract final class AppUserModel {
  static AppUser fromFirebase(User user) {
    return AppUser(
      uid: user.uid,
      email: user.email ?? '',
      name: user.displayName,
      photoUrl: user.photoURL,
    );
  }
}
