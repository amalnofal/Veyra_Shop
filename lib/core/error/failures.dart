/// A single, simple failure type that repositories throw and cubits display.
class Failure implements Exception {
  const Failure(this.message);

  final String message;

  @override
  String toString() => message;
}
