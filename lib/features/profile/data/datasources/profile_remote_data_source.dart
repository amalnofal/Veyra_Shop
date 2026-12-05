import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/error/failures.dart';

/// Account changes: the display name (Auth + `users/{uid}`) and the password.
class ProfileRemoteDataSource {
  ProfileRemoteDataSource(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  Future<void> updateName(String name) async {
    final user = _auth.currentUser;
    if (user == null) throw const Failure('Please sign in again.');
    try {
      // Needs the network, so an offline save fails with a clear error
      // instead of hanging on a queued write. `AuthCubit` picks up the new
      // name from `userChanges`.
      await user.updateDisplayName(name);
      // `set` with merge also repairs a missing user document.
      await _firestore.collection('users').doc(user.uid).set({
        'name': name,
        'email': ?user.email,
      }, SetOptions(merge: true));
    } on FirebaseException {
      throw const Failure(
        "We couldn't save your name. Check your connection and try again.",
      );
    }
  }

  /// Firebase asks for a recent sign-in before a password change, so the
  /// current password is verified first.
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final user = _auth.currentUser;
    final email = user?.email;
    if (user == null || email == null) {
      throw const Failure('Please sign in again.');
    }
    try {
      await user.reauthenticateWithCredential(
        EmailAuthProvider.credential(email: email, password: currentPassword),
      );
      await user.updatePassword(newPassword);
    } on FirebaseAuthException catch (e) {
      throw Failure(_passwordMessage(e.code));
    } on FirebaseException {
      throw const Failure('Something went wrong. Please try again.');
    }
  }

  String _passwordMessage(String code) {
    switch (code) {
      case 'wrong-password':
      case 'invalid-credential':
        return 'Your current password is incorrect.';
      case 'weak-password':
        return 'Please choose a stronger password.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'network-request-failed':
        return 'Could not reach the server. Check your connection and try again.';
      case 'requires-recent-login':
        return 'Please sign in again, then try once more.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}
