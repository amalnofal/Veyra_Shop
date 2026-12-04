import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/address.dart';
import '../models/address_model.dart';

/// Reads and writes `users/{uid}/addresses/{addressId}`.
class AddressRemoteDataSource {
  AddressRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _addresses(String uid) =>
      _firestore.collection('users').doc(uid).collection('addresses');

  Stream<List<Address>> watchAddresses(String uid) {
    return _addresses(uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => AddressModel.fromDoc(doc.id, doc.data()))
              .whereType<Address>()
              .toList(),
        );
  }

  /// One batch, so the old default is never left flagged next to the new one.
  /// Editing uses `update` (not `set`), so an address deleted on another
  /// device is not recreated without `createdAt`, which would hide it.
  Future<void> save(
    String uid,
    Address address, {
    List<String> demoteIds = const [],
  }) {
    final collection = _addresses(uid);
    final batch = _firestore.batch();

    if (address.id.isEmpty) {
      batch.set(collection.doc(), {
        ...AddressModel.toMap(address),
        'createdAt': FieldValue.serverTimestamp(),
      });
    } else {
      batch.update(collection.doc(address.id), AddressModel.toMap(address));
    }
    for (final id in demoteIds) {
      batch.update(collection.doc(id), {'isDefault': false});
    }
    return batch.commit();
  }

  Future<void> setDefault(
    String uid,
    String id, {
    List<String> demoteIds = const [],
  }) {
    final collection = _addresses(uid);
    final batch = _firestore.batch()
      ..update(collection.doc(id), {'isDefault': true});
    for (final other in demoteIds) {
      batch.update(collection.doc(other), {'isDefault': false});
    }
    return batch.commit();
  }

  Future<void> remove(String uid, String id) {
    return _addresses(uid).doc(id).delete();
  }
}
