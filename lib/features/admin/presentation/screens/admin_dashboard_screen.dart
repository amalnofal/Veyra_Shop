import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/empty_state.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin panel')),
      body: const SafeArea(
        child: EmptyState(
          icon: Icons.admin_panel_settings_outlined,
          title: "You're signed in as an admin",
          message: 'Product and order management will appear here.',
        ),
      ),
    );
  }
}
