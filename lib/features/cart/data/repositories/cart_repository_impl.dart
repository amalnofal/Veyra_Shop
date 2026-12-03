import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_remote_data_source.dart';

class CartRepositoryImpl implements CartRepository {
  CartRepositoryImpl(this._remote);

  final CartRemoteDataSource _remote;

  @override
  Stream<List<CartItem>> watchItems(String uid) => _remote.watchItems(uid);

  @override
  Future<void> add(String uid, int productId, int quantity) =>
      _remote.add(uid, productId, quantity);

  @override
  Future<void> setQuantity(String uid, int productId, int quantity) =>
      _remote.setQuantity(uid, productId, quantity);

  @override
  Future<void> remove(String uid, int productId) =>
      _remote.remove(uid, productId);
}
