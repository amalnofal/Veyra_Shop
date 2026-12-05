/// Changes to the signed-in account. Each method throws a `Failure` with a
/// readable message when it cannot finish.
abstract class ProfileRepository {
  /// Saves the name as the account display name and in the user document.
  Future<void> updateName(String name);

  /// Verifies [currentPassword], then sets [newPassword].
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });
}
