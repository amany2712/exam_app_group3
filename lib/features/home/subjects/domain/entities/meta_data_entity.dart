import 'package:equatable/equatable.dart';

class MetadataEntity extends Equatable {
  final int? currentPage;
  final int? numberOfPages;
  final int? limit;

  MetadataEntity({
    this.currentPage,
    this.numberOfPages,
    this.limit,
  });
  @override
  List<Object?> get props => [
    currentPage,
    numberOfPages,
    limit
  ];
}
   