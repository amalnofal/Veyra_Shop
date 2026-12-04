import 'package:equatable/equatable.dart';

import '../../../products/presentation/cubit/list_status.dart';
import '../../domain/entities/address.dart';

class AddressesState extends Equatable {
  const AddressesState({
    this.items = const [],
    this.status = ListStatus.loading,
  });

  /// Saved addresses, newest first.
  final List<Address> items;
  final ListStatus status;

  /// The flagged default, or the newest address when none is flagged
  /// (for example right after the default was deleted).
  Address? get defaultAddress {
    for (final address in items) {
      if (address.isDefault) return address;
    }
    return items.isEmpty ? null : items.first;
  }

  /// The address with [id] if it still exists, otherwise the default one.
  /// Checkout uses it so a deleted or not yet chosen address falls back.
  Address? resolve(String? id) {
    for (final address in items) {
      if (address.id == id) return address;
    }
    return defaultAddress;
  }

  @override
  List<Object?> get props => [items, status];
}
