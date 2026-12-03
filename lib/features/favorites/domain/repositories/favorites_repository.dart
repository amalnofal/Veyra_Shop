abstract class FavoritesRepository {
  /// Favorite product ids of [uid], newest first. Emits on every change.
  Stream<List<int>> watchIds(String uid);

  Future<void> add(String uid, int productId);

  Future<void> remove(String uid, int productId);
}
