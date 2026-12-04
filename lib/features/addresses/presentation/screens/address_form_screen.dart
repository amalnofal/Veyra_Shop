import 'package:material_ui/material_ui.dart';

import '../../domain/entities/address.dart';
import '../widgets/address_form.dart';

class AddressFormScreen extends StatelessWidget {
  const AddressFormScreen({super.key, this.address});

  /// The address being edited, or null to add a new one.
  final Address? address;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(address == null ? 'Add address' : 'Edit address'),
      ),
      body: SafeArea(child: AddressForm(address: address)),
    );
  }
}
