import 'package:equatable/equatable.dart';

class SubjectEntity extends Equatable {
  final String? id;
  final String? name;
  final String? image;

  const SubjectEntity({
    this.id, 
    this.name, 
    this.image
    });

  @override
  List<Object?> get props => [
    id,
    name,
    image
  ];

}