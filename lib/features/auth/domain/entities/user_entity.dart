import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String? id;
  final String? username;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? email;

  const UserEntity({
    this.id,
    this.username,
    this.firstName,
    this.lastName,
    this.phone,
    this.email,
  });

  @override
  List<Object?> get props => [id, username, firstName, lastName, phone, email];
}