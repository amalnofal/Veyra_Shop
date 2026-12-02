import 'package:equatable/equatable.dart';

import 'form_status.dart';

class AuthFormState extends Equatable {
  const AuthFormState({this.status = FormStatus.initial, this.error});

  final FormStatus status;
  final String? error;

  bool get isSubmitting => status == FormStatus.submitting;

  @override
  List<Object?> get props => [status, error];
}
