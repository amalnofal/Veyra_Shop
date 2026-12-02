import 'package:material_ui/material_ui.dart';

class ImagePlaceholder extends StatelessWidget {
  const ImagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: Color(0xFFECEBE4),
      child: Center(
        child: Icon(
          Icons.shopping_bag_outlined,
          size: 36,
          color: Color(0xFF8C907E),
        ),
      ),
    );
  }
}
