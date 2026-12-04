import '../../domain/entities/address.dart';

abstract final class AddressModel {
  /// Returns null for documents that are not a usable address.
  static Address? fromDoc(String id, Map<String, dynamic> data) {
    final street = data['street'] as String? ?? '';
    final city = data['city'] as String? ?? '';
    if (street.isEmpty || city.isEmpty) return null;

    return Address(
      id: id,
      fullName: data['fullName'] as String? ?? '',
      phone: data['phone'] as String? ?? '',
      street: street,
      city: city,
      notes: data['notes'] as String? ?? '',
      isDefault: data['isDefault'] as bool? ?? false,
    );
  }

  static Map<String, dynamic> toMap(Address address) => {
    'fullName': address.fullName,
    'phone': address.phone,
    'street': address.street,
    'city': address.city,
    'notes': address.notes,
    'isDefault': address.isDefault,
  };
}
