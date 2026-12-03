import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../products/presentation/cubit/list_status.dart';
import '../../domain/repositories/favorites_repository.dart';
import 'favorites_state.dart';

/// App-wide favorite ids for the signed-in user, kept live from Firestore.
class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._repository, this._auth) : super(const FavoritesState()) {
    _authSubscription = _auth.stream.listen(_onAuth);
    _onAuth(_auth.state);
  }

  final FavoritesRepository _repository;
  final AuthCubit _auth;
  late final StreamSubscription<AuthState> _authSubscription;
  StreamSubscription<List<int>>? _idsSubscription;
  String? _uid;

  void _onAuth(AuthState auth) {
    final uid = auth.user?.uid;
    if (uid == _uid) return;
    _uid = uid;
    _listen(uid);
  }

  void _listen(String? uid) {
    _idsSubscription?.cancel();
    _idsSubscription = null;
    emit(const FavoritesState());
    if (uid == null) return;

    _idsSubscription = _repository
        .watchIds(uid)
        .listen(
          (ids) => emit(FavoritesState(ids: ids, status: ListStatus.success)),
          onError: (_) =>
              emit(const FavoritesState(status: ListStatus.failure)),
        );
  }

  void retry() => _listen(_uid);

  /// Fire and forget: the live snapshot updates the UI at once, and restores
  /// the real state if Firestore rejects the write.
  Future<void> toggle(int productId) async {
    final uid = _uid;
    if (uid == null) return;
    try {
      if (state.contains(productId)) {
        await _repository.remove(uid, productId);
      } else {
        await _repository.add(uid, productId);
      }
    } catch (_) {}
  }

  @override
  Future<void> close() {
    _authSubscription.cancel();
    _idsSubscription?.cancel();
    return super.close();
  }
}
