import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_text_styles.dart';

class FilterSectionLabel extends StatelessWidget {
  const FilterSectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(text, style: context.textStyles.label),
    );
  }
}
