import 'package:material_ui/material_ui.dart';

/// Android's default stretch effect when a list is pulled past its end
/// distorts the whole screen, text included. This keeps normal scrolling and
/// drops that effect.
class AppScrollBehavior extends MaterialScrollBehavior {
  const AppScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) => child;
}
