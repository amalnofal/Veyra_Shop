import '../../domain/entities/address.dart';
import '../../domain/repositories/address_repository.dart';
import '../datasources/address_remote_data_source.dart';

class AddressRepositoryImpl implements AddressRepository {
  AddressRepositoryImpl(this._remote);

  final AddressRemoteDataSource _remote;

  @override
  Stream<List<Address>> watchAddresses(String uid) =>
      _remote.watchAddresses(uid);

  @override
  Future<void> save(
    String uid,
    Address address, {
    List<String> demoteIds = const [],
  }) => _remote.save(uid, address, demoteIds: demoteIds);

  @override
  Future<void> setDefault(
    String uid,
    String id, {
    List<String> demoteIds = const [],
  }) => _remote.setDefault(uid, id, demoteIds: demoteIds);

  @override
  Future<void> remove(String uid, String id) => _remote.remove(uid, id);
}
