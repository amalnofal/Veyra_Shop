import 'package:material_ui/material_ui.dart';

import '../../../../../core/utils/responsive.dart';
import '../../../../../core/widgets/section_header.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({
    super.key,
    required this.label,
    required this.title,
    required this.actionLabel,
    required this.onAction,
    required this.child,
  });

  final String label;
  final String title;
  final String actionLabel;
  final VoidCallback onAction;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(padding, 34, padding, 16),
          child: SectionHeader(
            label: label,
            title: title,
            actionLabel: actionLabel,
            onAction: onAction,
          ),
        ),
        child,
      ],
    );
  }
}
