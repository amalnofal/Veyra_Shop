import 'package:material_ui/material_ui.dart';

class NavItem {
  const NavItem(this.label, this.icon, this.activeIcon);

  final String label;
  final IconData icon;
  final IconData activeIcon;

  /// Position of the Bag tab, where the cart count badge is shown.
  static const bagIndex = 3;

  /// Same order as the router branches.
  static const tabs = [
    NavItem('Home', Icons.home_outlined, Icons.home_rounded),
    NavItem('Categories', Icons.grid_view_outlined, Icons.grid_view_rounded),
    NavItem('Saved', Icons.favorite_border_rounded, Icons.favorite_rounded),
    NavItem('Bag', Icons.shopping_bag_outlined, Icons.shopping_bag_rounded),
    NavItem('Profile', Icons.person_outline_rounded, Icons.person_rounded),
  ];
}
