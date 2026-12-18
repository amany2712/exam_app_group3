import 'package:equatable/equatable.dart';

class VerifyResetCodeEntity extends Equatable {
  final String? message;

  const VerifyResetCodeEntity({
    this.message,
  });

  @override
  List<Object?> get props => [message];
}
