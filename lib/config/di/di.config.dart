// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../core/network/auth_interceptor.dart' as _i388;
import '../../core/storage/token_storage.dart' as _i1001;
import '../../features/auth/api/api_client/api_client.dart' as _i658;
import '../../features/auth/api/data_sources/auth_remote_data_source_impl.dart'
    as _i405;
import '../../features/auth/data/data_sources/remote/auth_remote_data_source.dart'
    as _i432;
import '../../features/auth/data/repo/auth_repo_impl.dart' as _i984;
import '../../features/auth/domain/repo/auth_repo.dart' as _i170;
import '../../features/auth/domain/usecases/forget_password_usecase.dart'
    as _i948;
import '../../features/auth/domain/usecases/reset_password_usecase.dart'
    as _i474;
import '../../features/auth/domain/usecases/sign_in_usecase.dart' as _i259;
import '../../features/auth/domain/usecases/sign_up_usecase.dart' as _i860;
import '../../features/auth/domain/usecases/vserify_reset_code.dart' as _i244;
import '../../features/auth/presentation/cubit/auth_view_model.dart' as _i745;
import '../../features/exams/api/api_client/exams_api_client.dart' as _i188;
import '../../features/exams/api/data_source/remote/exam_remote_data_source_impl.dart'
    as _i1070;
import '../../features/exams/data/data_source/remote/exam_remote_data_source.dart'
    as _i69;
import '../../features/exams/data/repo/exam_repo_impl.dart' as _i639;
import '../../features/exams/domain/repo/exam_repo.dart' as _i356;
import '../../features/exams/domain/usecases/check_questions.dart' as _i590;
import '../../features/exams/domain/usecases/get_all_questions_on_exam.dart'
    as _i525;
import '../../features/exams/domain/usecases/get_exam_by_id.dart' as _i6;
import '../../features/exams/presentation/cubit/exam_view_model.dart' as _i686;
import '../../features/home/subjects/api/api_client/home_api_client.dart'
    as _i29;
import '../../features/home/subjects/api/data_sources/remote_data_source_impl.dart'
    as _i721;
import '../../features/home/subjects/data/data_sources/remote_data_source.dart'
    as _i113;
import '../../features/home/subjects/data/repo/home_repo_impl.dart' as _i277;
import '../../features/home/subjects/domain/repo/home_repo.dart' as _i235;
import '../../features/home/subjects/domain/usecases/get_all_exams_usecase.dart'
    as _i927;
import '../../features/home/subjects/domain/usecases/get_all_subjects_usecase.dart'
    as _i518;
import '../../features/home/subjects/domain/usecases/get_exam_details.dart'
    as _i500;
import '../../features/home/subjects/presentation/cubit/subjects_view_model.dart'
    as _i647;
import '../dio/dio_module.dart' as _i977;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.lazySingleton<_i1001.TokenStorage>(() => _i1001.TokenStorage());
    gh.lazySingleton<_i388.AuthInterceptor>(
      () => _i388.AuthInterceptor(gh<_i1001.TokenStorage>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => dioModule.provideDio(gh<_i388.AuthInterceptor>()),
    );
    gh.lazySingleton<_i658.AuthApiClient>(
      () => _i658.AuthApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i188.ExamsApiClient>(
      () => _i188.ExamsApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i29.HomeApiClient>(() => _i29.HomeApiClient(gh<_i361.Dio>()));
    gh.factory<_i113.RemoteDataSource>(
      () => _i721.RemoteDataSourceImpl(homeApiClient: gh<_i29.HomeApiClient>()),
    );
    gh.factory<_i69.ExamRemoteDataSource>(
      () => _i1070.ExamRemoteDataSourceImpl(
        apiClient: gh<_i188.ExamsApiClient>(),
      ),
    );
    gh.factory<_i432.AuthRemoteDataSource>(
      () => _i405.AuthRemoteDataSourceImpl(gh<_i658.AuthApiClient>()),
    );
    gh.factory<_i235.HomeRepo>(
      () => _i277.HomeRepoImpl(remoteDataSource: gh<_i113.RemoteDataSource>()),
    );
    gh.lazySingleton<_i356.ExamRepo>(
      () => _i639.ExamRepoImpl(
        examRemoteDataSource: gh<_i69.ExamRemoteDataSource>(),
      ),
    );
    gh.factory<_i927.GetAllExamsUsecase>(
      () => _i927.GetAllExamsUsecase(homeRepo: gh<_i235.HomeRepo>()),
    );
    gh.factory<_i518.GetAllSubjectsUsecase>(
      () => _i518.GetAllSubjectsUsecase(homeRepo: gh<_i235.HomeRepo>()),
    );
    gh.factory<_i500.GetExamDetailsUseCase>(
      () => _i500.GetExamDetailsUseCase(homeRepo: gh<_i235.HomeRepo>()),
    );
    gh.factory<_i170.AuthRepo>(
      () => _i984.AuthRepoImpl(gh<_i432.AuthRemoteDataSource>()),
    );
    gh.factory<_i647.SubjectsViewModel>(
      () => _i647.SubjectsViewModel(
        getAllSubjectsUsecase: gh<_i518.GetAllSubjectsUsecase>(),
        getAllExamsUsecase: gh<_i927.GetAllExamsUsecase>(),
        getExamDetailsUseCase: gh<_i500.GetExamDetailsUseCase>(),
      ),
    );
    gh.factory<_i590.CheckQuestionsUseCase>(
      () => _i590.CheckQuestionsUseCase(repo: gh<_i356.ExamRepo>()),
    );
    gh.factory<_i525.GetAllQuestionsOnExamUseCase>(
      () => _i525.GetAllQuestionsOnExamUseCase(repo: gh<_i356.ExamRepo>()),
    );
    gh.factory<_i6.GetExamByIdUseCase>(
      () => _i6.GetExamByIdUseCase(repo: gh<_i356.ExamRepo>()),
    );
    gh.factory<_i686.ExamViewModel>(
      () => _i686.ExamViewModel(
        gh<_i6.GetExamByIdUseCase>(),
        gh<_i525.GetAllQuestionsOnExamUseCase>(),
        gh<_i590.CheckQuestionsUseCase>(),
      ),
    );
    gh.factory<_i948.ForgetPasswordUsecase>(
      () => _i948.ForgetPasswordUsecase(gh<_i170.AuthRepo>()),
    );
    gh.factory<_i474.ResetPasswordUsecase>(
      () => _i474.ResetPasswordUsecase(gh<_i170.AuthRepo>()),
    );
    gh.factory<_i259.SignInUseCase>(
      () => _i259.SignInUseCase(gh<_i170.AuthRepo>()),
    );
    gh.factory<_i860.SignUpUseCase>(
      () => _i860.SignUpUseCase(gh<_i170.AuthRepo>()),
    );
    gh.factory<_i244.VErifyResetCodeUsecase>(
      () => _i244.VErifyResetCodeUsecase(gh<_i170.AuthRepo>()),
    );
    gh.factory<_i745.AuthViewModel>(
      () => _i745.AuthViewModel(
        gh<_i860.SignUpUseCase>(),
        gh<_i259.SignInUseCase>(),
        gh<_i1001.TokenStorage>(),
        gh<_i948.ForgetPasswordUsecase>(),
        gh<_i244.VErifyResetCodeUsecase>(),
        gh<_i474.ResetPasswordUsecase>(),
      ),
    );
    return this;
  }
}

class _$DioModule extends _i977.DioModule {}
