import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../domain/repositories/admin_repository.dart';

/// App-wide: `true` while the signed-in user is an admin.
class AdminCubit extends Cubit<bool> {
  AdminCubit(this._repository, this._auth) : super(false) {
    _authSubscription = _auth.stream.listen(_onAuth);
    _onAuth(_auth.state);
  }

  final AdminRepository _repository;
  final AuthCubit _auth;
  late final StreamSubscription<AuthState> _authSubscription;
  StreamSubscription<bool>? _roleSubscription;
  String? _uid;

  void _onAuth(AuthState auth) {
    final uid = auth.user?.uid;
    if (uid == _uid) return;
    _uid = uid;

    _roleSubscription?.cancel();
    _roleSubscription = null;
    emit(false);
    if (uid == null) return;

    // A read error (for example before the rules are published) means
    // "not an admin".
    _roleSubscription = _repository
        .watchIsAdmin(uid)
        .listen((isAdmin) => emit(isAdmin), onError: (_) => emit(false));
  }

  @override
  Future<void> close() {
    _authSubscription.cancel();
    _roleSubscription?.cancel();
    return super.close();
  }
}
