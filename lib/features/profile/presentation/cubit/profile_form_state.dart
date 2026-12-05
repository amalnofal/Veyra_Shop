import 'package:equatable/equatable.dart';

import '../../../auth/presentation/cubit/form_status.dart';

/// Submit state shared by the Edit name and Change password forms.
class ProfileFormState extends Equatable {
  const ProfileFormState({this.status = FormStatus.initial, this.error});

  final FormStatus status;
  final String? error;

  bool get isSubmitting => status == FormStatus.submitting;

  @override
  List<Object?> get props => [status, error];
}
