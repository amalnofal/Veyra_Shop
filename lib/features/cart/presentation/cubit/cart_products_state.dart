import 'package:equatable/equatable.dart';

import '../../../products/presentation/cubit/list_status.dart';
import '../../domain/entities/cart_line.dart';
import '../../domain/entities/cart_summary.dart';

class CartProductsState extends Equatable {
  const CartProductsState({
    this.status = ListStatus.loading,
    this.lines = const [],
  });

  final ListStatus status;
  final List<CartLine> lines;

  CartSummary get summary => CartSummary.fromLines(lines);

  @override
  List<Object?> get props => [status, lines];
}
