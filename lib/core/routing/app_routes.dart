abstract final class AppRoutes {
  static const home = '/home';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';

  /// Screens a signed-out user is allowed to see.
  static const authRoutes = {login, register, forgotPassword};
}