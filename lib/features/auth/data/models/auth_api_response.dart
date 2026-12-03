import 'package:exam_app/features/auth/data/models/user.dart';
import 'package:exam_app/features/auth/domain/entities/auth_entity.dart';
import 'package:exam_app/features/auth/domain/entities/user_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_api_response.g.dart';

@JsonSerializable()
class AuthApiResponse {
  @JsonKey(name: "message")
  final String? message;
  @JsonKey(name: "token")
  final String? token;
  @JsonKey(name: "user")
  final User? user;

  AuthApiResponse({this.message, this.token, this.user});

  factory AuthApiResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AuthApiResponseToJson(this);

  AuthEntity toEntity() {
    UserEntity newUser = UserEntity(
      id: user?.id,
      email: user?.email,
      firstName: user?.firstName,
      lastName: user?.lastName,
      username: user?.username,
      phone: user?.phone,
    );
    return AuthEntity(user: newUser, message: message, token: token);
  }
}
