import 'package:material_ui/material_ui.dart';

import '../models/nav_item.dart';
import 'nav_button.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.badges = const {},
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  /// Tab index -> counter shown over its icon.
  final Map<int, int> badges;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x14172033),
            blurRadius: 14,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            for (var i = 0; i < NavItem.tabs.length; i++)
              Expanded(
                child: NavButton(
                  item: NavItem.tabs[i],
                  selected: i == currentIndex,
                  badgeCount: badges[i] ?? 0,
                  onTap: () => onTap(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
