import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_form_state.dart';
import 'form_status.dart';

/// Submit state of the login, register and reset-password forms.
/// Navigation after login/register is driven by `AuthCubit`.
class AuthFormCubit extends Cubit<AuthFormState> {
  AuthFormCubit(this._repository) : super(const AuthFormState());

  final AuthRepository _repository;

  Future<void> signIn({required String email, required String password}) {
    return _run(
      () => _repository.signIn(email: email.trim(), password: password),
    );
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) {
    return _run(
      () => _repository.register(
        name: name.trim(),
        email: email.trim(),
        password: password,
      ),
    );
  }

  Future<void> sendPasswordReset(String email) {
    return _run(() => _repository.sendPasswordReset(email.trim()));
  }

  Future<void> _run(Future<void> Function() action) async {
    if (state.isSubmitting) return;
    emit(const AuthFormState(status: FormStatus.submitting));
    try {
      await action();
      if (isClosed) return;
      emit(const AuthFormState(status: FormStatus.success));
    } on Failure catch (e) {
      if (isClosed) return;
      emit(AuthFormState(status: FormStatus.failure, error: e.message));
    } catch (_) {
      if (isClosed) return;
      emit(
        const AuthFormState(
          status: FormStatus.failure,
          error: 'Something went wrong. Please try again.',
        ),
      );
    }
  }
}
