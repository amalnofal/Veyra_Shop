import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/empty_state.dart';

/// Placeholder tab until the Firebase features are built.
class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({
    super.key,
    required this.icon,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: EmptyState(
          icon: icon,
          title: title,
          message: 'This section is coming in the next step.',
          actionLabel: actionLabel,
          onAction: onAction,
        ),
      ),
    );
  }
}
