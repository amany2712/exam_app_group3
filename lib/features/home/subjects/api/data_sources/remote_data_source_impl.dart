import 'package:exam_app/features/home/subjects/api/api_client/home_api_client.dart';
import 'package:exam_app/features/home/subjects/data/data_sources/remote_data_source.dart';
import 'package:exam_app/features/home/subjects/data/models/subjects_response.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: RemoteDataSource)
class RemoteDataSourceImpl implements RemoteDataSource {

  HomeApiClient homeApiClient;

  RemoteDataSourceImpl({required this.homeApiClient});

  
  @override
  Future<SubjectsResponse> getAllSubjects() {
    // Implementation for fetching all subjects
    throw UnimplementedError();
  }

}