import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/storage/token_storage.dart';
import 'package:exam_app/features/auth/domain/entities/auth_entity.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_up_request.dart';
import 'package:exam_app/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:exam_app/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_event.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthViewModel extends Cubit<AuthState> {
  final SignUpUseCase _signUpUseCase;
  final SignInUseCase _signInUseCase;
  final TokenStorage _tokenStorage;

  AuthViewModel(
      this._signUpUseCase,
      this._signInUseCase,
      this._tokenStorage,
      ) : super(AuthState.initial());

  void doEvent(AuthEvent authEvent) {
    switch (authEvent) {
      case SignUpEvent():
        _signUp(authEvent.userData);
      case SignInEvent():
        _signIn(authEvent.userData, rememberMe: authEvent.rememberMe);
    }
  }

  Future<void> _signUp(SignUpRequest userData) async {
    emit(state.copyWith(
      authState: state.authState.copyWith(
        isLoading: true,
        errMsg: null,
        data: null,
      ),
    ));

    final apiResult = await _signUpUseCase.signUpCall(userData);

    switch (apiResult) {
      case SuccessBaseResponse<AuthEntity>():
      // Sign up does not create a session, so no token is saved here.
        emit(state.copyWith(
          authState: state.authState.copyWith(
            isLoading: false,
            errMsg: null,
            data: apiResult.data,
          ),
        ));
      case ErrorBaseResponse<AuthEntity>():
        emit(state.copyWith(
          authState: state.authState.copyWith(
            isLoading: false,
            errMsg: apiResult.errMessage,
            data: null,
          ),
        ));
    }
  }

  Future<void> _signIn(
      SignInRequest userData, {
        required bool rememberMe,
      }) async {
    emit(state.copyWith(
      authState: state.authState.copyWith(
        isLoading: true,
        errMsg: null,
        data: null,
      ),
    ));

    final apiResult = await _signInUseCase.signInCall(userData);

    switch (apiResult) {
      case SuccessBaseResponse<AuthEntity>():
        final token = apiResult.data.token;
        if (token == null || token.isEmpty) {
          emit(state.copyWith(
            authState: state.authState.copyWith(
              isLoading: false,
              errMsg: AppStrings.unExpectedServerResponse,
              data: null,
            ),
          ));
          return;
        }
        // Save BEFORE emitting success so the router/Home already has it.
        // persist == true only when "Remember me" was ticked.
        await _tokenStorage.saveToken(token, persist: rememberMe);
        emit(state.copyWith(
          authState: state.authState.copyWith(
            isLoading: false,
            errMsg: null,
            data: apiResult.data,
          ),
        ));
      case ErrorBaseResponse<AuthEntity>():
        emit(state.copyWith(
          authState: state.authState.copyWith(
            isLoading: false,
            errMsg: apiResult.errMessage,
            data: null,
          ),
        ));
    }
  }
}