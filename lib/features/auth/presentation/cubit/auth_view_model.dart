import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/storage/token_storage.dart';
import 'package:exam_app/features/auth/domain/entities/auth_entity.dart';
import 'package:exam_app/features/auth/domain/usecases/forget_password_usecase.dart';
import 'package:exam_app/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:exam_app/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:exam_app/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:exam_app/features/auth/domain/usecases/vserify_reset_code.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_event.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthViewModel extends Cubit<AuthState> {
  final SignUpUseCase _signUpUseCase;
  final SignInUseCase _signInUseCase;
  final TokenStorage _tokenStorage;

  final ForgetPasswordUsecase _forgetPasswordUseCase;
  final VErifyResetCodeUsecase _verifyResetCodeUseCase;
  final ResetPasswordUsecase _resetPasswordUseCase;

  AuthViewModel(
      this._signUpUseCase,
      this._signInUseCase,
      this._tokenStorage,
      this._forgetPasswordUseCase,
      this._verifyResetCodeUseCase,
      this._resetPasswordUseCase,
      ) : super(AuthState());

  // ================= EVENTS =================

  void doEvent(AuthEvent authEvent) {
    switch (authEvent) {
      case SignUpEvent():
        _signUp(authEvent);

      case SignInEvent():
        _signIn(authEvent);

      case ForgetPasswordEvent():
        _forgetPassword(authEvent);

      case VerifyResetCodeEvent():
        _verifyResetCode(authEvent);

      case ResetPasswordEvent():
        _resetPassword(authEvent);
    }
  }

  // ================= SIGN UP =================

  Future<void> _signUp(SignUpEvent event) async {
    emit(
      state.copyWith(
        authState: state.authState.copyWith(
          isLoading: true,
          clearError: true,
        ),
      ),
    );

    final result = await _signUpUseCase.signUpCall(
      event.userData,
    );

    switch (result) {
      case SuccessBaseResponse<AuthEntity>():
        emit(
          state.copyWith(
            authState: state.authState.copyWith(
              isLoading: false,
              data: result.data,
              clearError: true,
            ),
          ),
        );

      case ErrorBaseResponse<AuthEntity>():
        emit(
          state.copyWith(
            authState: state.authState.copyWith(
              isLoading: false,
              errMsg: result.errMessage,
            ),
          ),
        );
    }
  }

  // ================= SIGN IN =================

  Future<void> _signIn(SignInEvent event) async {
    emit(
      state.copyWith(
        authState: state.authState.copyWith(
          isLoading: true,
          clearError: true,
        ),
      ),
    );

    final result = await _signInUseCase.signInCall(
      event.userData,
    );

    switch (result) {
      case SuccessBaseResponse<AuthEntity>():
        final token = result.data.token;

        if (token == null || token.isEmpty) {
          emit(
            state.copyWith(
              authState: state.authState.copyWith(
                isLoading: false,
                errMsg: AppStrings.unExpectedServerResponse,
              ),
            ),
          );
          return;
        }

        // Save token before emitting success.
        await _tokenStorage.saveToken(
          token,
          persist: event.rememberMe,
        );

        emit(
          state.copyWith(
            authState: state.authState.copyWith(
              isLoading: false,
              data: result.data,
              clearError: true,
            ),
          ),
        );

      case ErrorBaseResponse<AuthEntity>():
        emit(
          state.copyWith(
            authState: state.authState.copyWith(
              isLoading: false,
              errMsg: result.errMessage,
            ),
          ),
        );
    }
  }

  // ================= FORGET PASSWORD =================

  Future<void> _forgetPassword(
      ForgetPasswordEvent event,
      ) async {
    emit(
      state.copyWith(
        forgotPasswordState: state.forgotPasswordState.copyWith(
          isLoading: true,
          clearError: true,
        ),
      ),
    );

    final result = await _forgetPasswordUseCase.forgetPasswordCall(
      event.request,
    );

    switch (result) {
      case SuccessBaseResponse():
        emit(
          state.copyWith(
            forgotPasswordState: state.forgotPasswordState.copyWith(
              isLoading: false,
              data: result.data,
              clearError: true,
            ),
          ),
        );

      case ErrorBaseResponse():
        emit(
          state.copyWith(
            forgotPasswordState: state.forgotPasswordState.copyWith(
              isLoading: false,
              errMsg: result.errMessage,
            ),
          ),
        );
    }
  }

  // ================= VERIFY RESET CODE =================

  Future<void> _verifyResetCode(
      VerifyResetCodeEvent event,
      ) async {
    emit(
      state.copyWith(
        verifyResetCodeState: state.verifyResetCodeState.copyWith(
          isLoading: true,
          clearError: true,
        ),
      ),
    );

    final result = await _verifyResetCodeUseCase.verifyResetCodeCall(
      event.request,
    );

    switch (result) {
      case SuccessBaseResponse():
        emit(
          state.copyWith(
            verifyResetCodeState: state.verifyResetCodeState.copyWith(
              isLoading: false,
              data: result.data,
              clearError: true,
            ),
          ),
        );

      case ErrorBaseResponse():
        emit(
          state.copyWith(
            verifyResetCodeState: state.verifyResetCodeState.copyWith(
              isLoading: false,
              errMsg: result.errMessage,
            ),
          ),
        );
    }
  }

  // ================= RESET PASSWORD =================

  Future<void> _resetPassword(
      ResetPasswordEvent event,
      ) async {
    emit(
      state.copyWith(
        resetPasswordState: state.resetPasswordState.copyWith(
          isLoading: true,
          clearError: true,
        ),
      ),
    );

    final result = await _resetPasswordUseCase.resetPasswordCall(
      event.request,
    );

    switch (result) {
      case SuccessBaseResponse():
        emit(
          state.copyWith(
            resetPasswordState: state.resetPasswordState.copyWith(
              isLoading: false,
              data: result.data,
              clearError: true,
            ),
          ),
        );

      case ErrorBaseResponse():
        emit(
          state.copyWith(
            resetPasswordState: state.resetPasswordState.copyWith(
              isLoading: false,
              errMsg: result.errMessage,
            ),
          ),
        );
    }
  }
}
