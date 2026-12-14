import 'package:exam_app/features/home/subjects/data/data_sources/remote_data_source.dart';
import 'package:exam_app/features/home/subjects/domain/repo/home_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeRepo)
 class HomeRepoImpl implements HomeRepo {
  final RemoteDataSource remoteDataSource;

  HomeRepoImpl({required this.remoteDataSource});


}