import '../entities/address.dart';

abstract class AddressRepository {
  /// Addresses of [uid], newest first. Emits on every change.
  Stream<List<Address>> watchAddresses(String uid);

  /// Creates the address when its id is empty, otherwise updates it.
  /// [demoteIds] are addresses that stop being the default, in the same write.
  Future<void> save(
    String uid,
    Address address, {
    List<String> demoteIds = const [],
  });

  Future<void> setDefault(
    String uid,
    String id, {
    List<String> demoteIds = const [],
  });

  Future<void> remove(String uid, String id);
}
