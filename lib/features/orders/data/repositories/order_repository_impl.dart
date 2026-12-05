import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/order_remote_data_source.dart';

class OrderRepositoryImpl implements OrderRepository {
  OrderRepositoryImpl(this._remote);

  final OrderRemoteDataSource _remote;

  @override
  String newId(String uid) => _remote.newId(uid);

  @override
  Stream<List<Order>> watchOrders(String uid) => _remote.watchOrders(uid);

  @override
  Future<void> place(String uid, Order order) => _remote.place(uid, order);
}
