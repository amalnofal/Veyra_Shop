import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../products/domain/entities/product.dart';
import '../../../products/presentation/cubit/list_status.dart';
import '../../domain/repositories/cart_repository.dart';
import 'cart_state.dart';

/// What happened when a product was added to the cart.
enum AddToCartResult { added, stockLimit }

/// App-wide cart lines (product id + quantity) of the signed-in user,
/// kept live from Firestore. Product details come from DummyJSON.
class CartCubit extends Cubit<CartState> {
  CartCubit(this._repository, this._auth) : super(const CartState()) {
    _authSubscription = _auth.stream.listen(_onAuth);
    _onAuth(_auth.state);
  }

  final CartRepository _repository;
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
    emit(const CartState());
    if (uid == null) return;

    _itemsSubscription = _repository
        .watchItems(uid)
        .listen(
          (items) => emit(CartState(items: items, status: ListStatus.success)),
          onError: (_) => emit(const CartState(status: ListStatus.failure)),
        );
  }

  void retry() => _listen(_uid);

  /// The stock check is local and the write is fire and forget, so the UI
  /// answers at once even offline; the live snapshot shows the real result.
  AddToCartResult add(Product product, {int quantity = 1}) {
    final uid = _uid;
    if (uid == null) return AddToCartResult.stockLimit;
    if (state.quantityOf(product.id) + quantity > product.stock) {
      return AddToCartResult.stockLimit;
    }
    unawaited(_repository.add(uid, product.id, quantity).catchError((_) {}));
    return AddToCartResult.added;
  }

  /// Sets the exact quantity of a line already in the cart.
  /// Below 1 the line is removed. The stock limit is enforced by the UI.
  void setQuantity(int productId, int quantity) {
    final uid = _uid;
    if (uid == null) return;
    if (quantity < 1) {
      remove(productId);
      return;
    }
    unawaited(
      _repository.setQuantity(uid, productId, quantity).catchError((_) {}),
    );
  }

  void remove(int productId) {
    final uid = _uid;
    if (uid == null) return;
    unawaited(_repository.remove(uid, productId).catchError((_) {}));
  }

  @override
  Future<void> close() {
    _authSubscription.cancel();
    _itemsSubscription?.cancel();
    return super.close();
  }
}
