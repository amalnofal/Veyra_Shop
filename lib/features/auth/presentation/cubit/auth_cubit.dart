import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_state.dart';

/// App-wide session: who is signed in. Firebase restores it on app start.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(AuthRepository repository)
    : _repository = repository,
      super(_stateFor(repository.currentUser)) {
    _subscription = _repository.authChanges.listen(
      (user) => emit(_stateFor(user)),
    );
  }

  final AuthRepository _repository;
  late final StreamSubscription<AppUser?> _subscription;

  static AuthState _stateFor(AppUser? user) => user == null
      ? const AuthState.unauthenticated()
      : AuthState.authenticated(user);

  Future<void> signOut() => _repository.signOut();

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
