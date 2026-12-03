import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/responsive.dart';
import 'auth_brand_header.dart';

/// Brand header on top, the screen content below; scrolls with the keyboard.
class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding + 4;

    return Scaffold(
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AuthBrandHeader(),
            SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(padding, 28, padding, 28),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
