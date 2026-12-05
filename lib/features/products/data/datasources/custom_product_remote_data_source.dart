import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';
import '../models/product_model.dart';

/// Products added by an admin: `products/{id}`. New ids come from a counter
/// document (`meta/productCounter`) read and bumped in one transaction.
class CustomProductRemoteDataSource {
  CustomProductRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _products =>
      _firestore.collection('products');

  DocumentReference<Map<String, dynamic>> get _counter =>
      _firestore.collection('meta').doc('productCounter');

  /// Newest first.
  Future<List<Product>> getAll() async {
    try {
      final snapshot = await _products
          .orderBy('createdAt', descending: true)
          .get();
      final products = <Product>[];
      for (final doc in snapshot.docs) {
        final id = int.tryParse(doc.id);
        if (id != null) {
          products.add(ProductModel.fromJson({...doc.data(), 'id': id}));
        }
      }
      return products;
    } on FirebaseException {
      throw const Failure("We couldn't load your products. Please try again.");
    }
  }

  /// Creates the product when its id is 0, otherwise updates it.
  Future<void> save(Product product) async {
    try {
      if (product.id == 0) {
        await _create(product);
      } else {
        await _products.doc('${product.id}').update(ProductModel.toMap(product));
      }
    } on FirebaseException {
      throw const Failure(
        "We couldn't save the product. Check your connection and try again.",
      );
    }
  }

  Future<void> delete(int id) async {
    try {
      await _products.doc('$id').delete();
    } on FirebaseException {
      throw const Failure(
        "We couldn't delete the product. Check your connection and try again.",
      );
    }
  }

  Future<void> _create(Product product) {
    return _firestore.runTransaction((transaction) async {
      final counter = await transaction.get(_counter);
      final next =
          (counter.data()?['next'] as num?)?.toInt() ?? Product.customIdStart;

      transaction.set(_counter, {'next': next + 1});
      transaction.set(_products.doc('$next'), {
        ...ProductModel.toMap(product),
        'id': next,
        'createdAt': FieldValue.serverTimestamp(),
      });
    });
  }
}
