import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class PriceField extends StatelessWidget {
  const PriceField({super.key, required this.controller, required this.hint});

  final TextEditingController controller;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
      decoration: InputDecoration(hintText: hint, prefixText: '\$ '),
    );
  }
}
