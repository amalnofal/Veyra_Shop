abstract final class AppRoutes {
  static const home = '/home';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';

  static const addresses = '/addresses';
  static const addressForm = '/addresses/form';
  static const checkout = '/checkout';

  static const changePassword = '/profile/password';

  static const admin = '/admin';
  static const adminProducts = '/admin/products';
  static const adminProductForm = '/admin/products/form';
  static const adminOrders = '/admin/orders';
  static const adminOrderDetails = '/admin/orders/details';

  static const orders = '/orders';
  static String orderDetails(String id) => '/orders/$id';

  /// Screens a signed-out user is allowed to see.
  static const authRoutes = {login, register, forgotPassword};
}
