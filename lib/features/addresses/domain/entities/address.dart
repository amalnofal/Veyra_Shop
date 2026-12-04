import 'package:equatable/equatable.dart';

/// A delivery address. An empty [id] means it is not saved yet.
class Address extends Equatable {
  const Address({
    this.id = '',
    required this.fullName,
    required this.phone,
    required this.street,
    required this.city,
    this.notes = '',
    this.isDefault = false,
  });

  final String id;
  final String fullName;
  final String phone;
  final String street;
  final String city;
  final String notes;
  final bool isDefault;

  String get line => '$street, $city';

  Address withDefault(bool value) => Address(
    id: id,
    fullName: fullName,
    phone: phone,
    street: street,
    city: city,
    notes: notes,
    isDefault: value,
  );

  @override
  List<Object?> get props => [
    id,
    fullName,
    phone,
    street,
    city,
    notes,
    isDefault,
  ];
}
