import 'package:material_ui/material_ui.dart';

import '../widgets/change_password_form.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Change password')),
      body: const SafeArea(child: ChangePasswordForm()),
    );
  }
}
