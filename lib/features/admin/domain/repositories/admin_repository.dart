abstract class AdminRepository {
  /// Emits whether [uid] has an admin document, and again when it changes.
  Stream<bool> watchIsAdmin(String uid);
}
