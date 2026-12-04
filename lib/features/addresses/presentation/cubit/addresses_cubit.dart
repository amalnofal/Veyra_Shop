import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../products/presentation/cubit/list_status.dart';
import '../../domain/entities/address.dart';
import '../../domain/repositories/address_repository.dart';
import 'addresses_state.dart';

/// App-wide delivery addresses of the signed-in user, kept live from
/// Firestore. Used by the Addresses screen and by checkout.
class AddressesCubit extends Cubit<AddressesState> {
  AddressesCubit(this._repository, this._auth) : super(const AddressesState()) {
    _authSubscription = _auth.stream.listen(_onAuth);
    _onAuth(_auth.state);
  }

  final AddressRepository _repository;
  final AuthCubit _auth;
  late final StreamSubscription<AuthState> _authSubscription;
  StreamSubscription<dynamic>? _itemsSubscription;
  String? _uid;

  void _onAuth(AuthState auth) {
    final uid = auth.user?.uid;
    if (uid == _uid) return;
    _uid = uid;
    _listen(uid);
  }

  void _listen(String? uid) {
    _itemsSubscription?.cancel();
    _itemsSubscription = null;
    emit(const AddressesState());
    if (uid == null) return;

    _itemsSubscription = _repository
        .watchAddresses(uid)
        .listen(
          (items) =>
              emit(AddressesState(items: items, status: ListStatus.success)),
          onError: (_) =>
              emit(const AddressesState(status: ListStatus.failure)),
        );
  }

  void retry() => _listen(_uid);

  /// Creates or updates an address. The first address is always the default,
  /// and choosing a new default demotes the old one in the same write.
  /// Writes are fire and forget, so the UI never waits on the network.
  void save(Address address) {
    final uid = _uid;
    if (uid == null) return;

    final others = state.items.where((a) => a.id != address.id).toList();
    final isDefault = address.isDefault || others.isEmpty;
    final demoteIds = isDefault
        ? [
            for (final other in others)
              if (other.isDefault) other.id,
          ]
        : const <String>[];

    unawaited(
      _repository
          .save(uid, address.withDefault(isDefault), demoteIds: demoteIds)
          .catchError((_) {}),
    );
  }

  void setDefault(String id) {
    final uid = _uid;
    if (uid == null) return;

    final demoteIds = [
      for (final other in state.items)
        if (other.id != id && other.isDefault) other.id,
    ];
    unawaited(
      _repository.setDefault(uid, id, demoteIds: demoteIds).catchError((_) {}),
    );
  }

  void remove(String id) {
    final uid = _uid;
    if (uid == null) return;
    unawaited(_repository.remove(uid, id).catchError((_) {}));
  }

  @override
  Future<void> close() {
    _authSubscription.cancel();
    _itemsSubscription?.cancel();
    return super.close();
  }
}
