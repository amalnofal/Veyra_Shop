import '../entities/app_user.dart';

abstract class AuthRepository {
  AppUser? get currentUser;

  /// Emits the signed-in user, or null after sign out.
  Stream<AppUser?> get authChanges;

  Future<void> signIn({required String email, required String password});

  Future<void> register({
    required String name,
    required String email,
    required String password,
  });

  Future<void> sendPasswordReset(String email);

  Future<void> signOut();
}
