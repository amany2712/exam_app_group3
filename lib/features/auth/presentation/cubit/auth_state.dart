import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/auth/domain/entities/auth_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    required BaseState<AuthEntity> authState,
  }) = _AuthState;
  factory AuthState.initial() => AuthState(
    authState: BaseState<AuthEntity>(
      isLoading: false,
      errMsg: null,
      data: null,
    ),
  );
}
