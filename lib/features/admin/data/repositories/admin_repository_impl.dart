import '../../../orders/domain/entities/order_status.dart';
import '../../domain/entities/admin_order.dart';
import '../../domain/repositories/admin_repository.dart';
import '../datasources/admin_remote_data_source.dart';

class AdminRepositoryImpl implements AdminRepository {
  AdminRepositoryImpl(this._remote);

  final AdminRemoteDataSource _remote;

  @override
  Stream<bool> watchIsAdmin(String uid) => _remote.watchIsAdmin(uid);

  @override
  Stream<List<AdminOrder>> watchAllOrders() => _remote.watchAllOrders();

  @override
  Future<void> updateOrderStatus({
    required String uid,
    required String orderId,
    required OrderStatus status,
  }) => _remote.updateOrderStatus(uid: uid, orderId: orderId, status: status);
}
