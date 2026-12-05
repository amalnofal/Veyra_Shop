import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../auth/presentation/cubit/form_status.dart';
import '../../domain/repositories/profile_repository.dart';
import 'profile_form_state.dart';

class ChangePasswordCubit extends Cubit<ProfileFormState> {
  ChangePasswordCubit(this._repository) : super(const ProfileFormState());

  final ProfileRepository _repository;

  Future<void> submit({
    required String currentPassword,
    required String newPassword,
  }) async {
    if (state.isSubmitting) return;

    emit(const ProfileFormState(status: FormStatus.submitting));
    try {
      await _repository
          .changePassword(
            currentPassword: currentPassword,
            newPassword: newPassword,
          )
          .timeout(const Duration(seconds: 20));
      if (isClosed) return;
      emit(const ProfileFormState(status: FormStatus.success));
    } on Failure catch (e) {
      _fail(e.message);
    } on TimeoutException {
      _fail('Could not reach the server. Check your connection and try again.');
    } catch (_) {
      _fail('Something went wrong. Please try again.');
    }
  }

  void _fail(String message) {
    if (isClosed) return;
    emit(ProfileFormState(status: FormStatus.failure, error: message));
  }
}
