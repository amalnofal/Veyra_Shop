import 'package:equatable/equatable.dart';

import '../../../auth/presentation/cubit/form_status.dart';
import '../../../products/domain/entities/category.dart';
import '../../../products/presentation/cubit/list_status.dart';

class AdminProductFormState extends Equatable {
  const AdminProductFormState({
    this.categories = const [],
    this.categoriesStatus = ListStatus.loading,
    this.status = FormStatus.initial,
    this.error,
  });

  final List<ProductCategory> categories;
  final ListStatus categoriesStatus;

  /// Submit state of the form.
  final FormStatus status;
  final String? error;

  bool get isSubmitting => status == FormStatus.submitting;

  /// `error` is replaced on every call, so passing nothing clears it.
  AdminProductFormState copyWith({
    List<ProductCategory>? categories,
    ListStatus? categoriesStatus,
    FormStatus? status,
    String? error,
  }) {
    return AdminProductFormState(
      categories: categories ?? this.categories,
      categoriesStatus: categoriesStatus ?? this.categoriesStatus,
      status: status ?? this.status,
      error: error,
    );
  }

  @override
  List<Object?> get props => [categories, categoriesStatus, status, error];
}
