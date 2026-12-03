import '../../domain/repositories/favorites_repository.dart';
import '../datasources/favorites_remote_data_source.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl(this._remote);

  final FavoritesRemoteDataSource _remote;

  @override
  Stream<List<int>> watchIds(String uid) => _remote.watchIds(uid);

  @override
  Future<void> add(String uid, int productId) => _remote.add(uid, productId);

  @override
  Future<void> remove(String uid, int productId) =>
      _remote.remove(uid, productId);
}
