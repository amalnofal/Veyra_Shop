import 'package:material_ui/material_ui.dart';

class SkeletonCard extends StatelessWidget {
  const SkeletonCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Container(height: 9, width: 110, color: Colors.white),
        const SizedBox(height: 8),
        Container(height: 9, width: 60, color: Colors.white),
      ],
    );
  }
}
