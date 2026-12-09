
import 'package:exam_app/features/auth/domain/entities/forget_password_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'forget_password_response.g.dart';

@JsonSerializable()
class ForgetPasswordResponse {
  final String? message;

  ForgetPasswordResponse({
    this.message,
  });

  factory ForgetPasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$ForgetPasswordResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ForgetPasswordResponseToJson(this);
}

extension ForgetPasswordResponseMapper on ForgetPasswordResponse {
  ForgetPasswordEntity toEntity() {
    return ForgetPasswordEntity(
      message: message,
    );
  }
}
