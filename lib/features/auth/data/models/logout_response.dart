import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'logout_response.g.dart';

@JsonSerializable()
class LogoutResponse {
  @JsonKey(name: "message")
  final String message;

  LogoutResponse({
    required this.message,
  });
  factory LogoutResponse.fromJson(Map<String, dynamic> json) =>
      _$LogoutResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LogoutResponseToJson(this);


}
