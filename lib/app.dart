import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:veyra_shop/core/theme/app_theme.dart';

import 'core/routing/app_router.dart';

class VeyraShop extends StatefulWidget {
  const VeyraShop({super.key});

  @override
  State<VeyraShop> createState() => _VeyraAppState();
}

class _VeyraAppState extends State<VeyraShop> {
  late final GoRouter _router = createRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'VEYRA SHOP',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: _router,
      builder: (context, child) {
        return MediaQuery.withClampedTextScaling(
          minScaleFactor: 0.9,
          maxScaleFactor: 1.3,
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
