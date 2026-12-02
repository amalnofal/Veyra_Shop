import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/app_user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remote);

  final AuthRemoteDataSource _remote;

  @override
  AppUser? get currentUser {
    final user = _remote.currentUser;
    return user == null ? null : AppUserModel.fromFirebase(user);
  }

  @override
  Stream<AppUser?> get authChanges => _remote.userChanges.map(
    (user) => user == null ? null : AppUserModel.fromFirebase(user),
  );

  @override
  Future<void> signIn({required String email, required String password}) =>
      _remote.signIn(email: email, password: password);

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) => _remote.register(name: name, email: email, password: password);

  @override
  Future<void> sendPasswordReset(String email) =>
      _remote.sendPasswordReset(email);

  @override
  Future<void> signOut() => _remote.signOut();
}
