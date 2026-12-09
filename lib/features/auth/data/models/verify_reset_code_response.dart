
import 'package:exam_app/features/auth/domain/entities/verify_reset_code_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'verify_reset_code_response.g.dart';

@JsonSerializable()
class VerifyResetCodeResponse {
  final String? message;

  VerifyResetCodeResponse({
    this.message,
  });

  factory VerifyResetCodeResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifyResetCodeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyResetCodeResponseToJson(this);
}

extension VerifyResetCodeResponseMapper on VerifyResetCodeResponse {
  VerifyResetCodeEntity toEntity() {
    return VerifyResetCodeEntity(message: message);
  }
}
