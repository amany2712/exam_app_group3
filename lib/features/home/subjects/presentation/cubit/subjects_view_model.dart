import 'package:exam_app/config/base_response/base_response.dart';
import 'package:exam_app/features/home/subjects/domain/usecases/get_all_exams_usecase.dart';
import 'package:exam_app/features/home/subjects/domain/usecases/get_all_subjects_usecase.dart';
import 'package:exam_app/features/home/subjects/domain/usecases/get_exam_details.dart';
import 'package:exam_app/features/home/subjects/presentation/cubit/subjects_event.dart';
import 'package:exam_app/features/home/subjects/presentation/cubit/subjects_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class SubjectsViewModel extends Cubit<SubjectsState> {
  GetAllSubjectsUsecase _getAllSubjectsUsecase;
  GetAllExamsUsecase _getAllExamsUsecase;
  GetExamDetailsUseCase _getExamDetailsUseCase;

  SubjectsViewModel({
    required this._getAllSubjectsUsecase,
    required this._getAllExamsUsecase,
    required this._getExamDetailsUseCase,
  }) : super(SubjectsState());

  Future<void> doEvent (SubjectsEvent event) async{
    switch(event){
      
      case GetAllSubjectsEvent():
        await _getAllSubjets();
      case GetAllExamsEvent():
        await _getAllExams(event.subjectId);
      case GetExamDetailsEvent():
        await _getExamDetails(event.examId);
    }
    
  }

  // Get all subjects
  Future <void> _getAllSubjets () async {
    emit(state.copyWith(
      subjectsState: state.subjectsState.copyWith(
        isLoading: true,
        clearError: true,
        clearData: true
        ),
    )
    );
    final response = await _getAllSubjectsUsecase();
    switch(response){
      case SuccessBaseResponse():
        emit(state.copyWith(
          subjectsState: state.subjectsState.copyWith(
            isLoading: false,
            data: response.data,
            clearError: true,
          ),
        ));
        break;
      case ErrorBaseResponse():
        emit(state.copyWith(
          subjectsState: state.subjectsState.copyWith(
            isLoading: false,
            errMsg: response.errMessage,
            clearData: true,
          ),
        ));
        break;
    }
  }

  // Get all exams
  Future<void> _getAllExams(String subjectId) async {
    emit(state.copyWith(
      examsState: state.examsState.copyWith(
        isLoading: true,
        clearError: true,
        clearData: true,
      ),
    ));

    final response = await _getAllExamsUsecase(subjectId);

    switch (response) {
      case SuccessBaseResponse():
        emit(state.copyWith(
          examsState: state.examsState.copyWith(
            isLoading: false,
            data: response.data,
            clearError: true,
          ),
        ));

      case ErrorBaseResponse():
        emit(state.copyWith(
          examsState: state.examsState.copyWith(
            isLoading: false,
            errMsg: response.errMessage,
            clearData: true,
          ),
        ));
    }
  }

  // Get exam details
   Future<void> _getExamDetails(String examId) async {
    emit(state.copyWith(
      examDetailsState: state.examDetailsState.copyWith(
        isLoading: true,
        clearError: true,
        clearData: true,
      ),
    ));

    final response = await _getExamDetailsUseCase(examId);

    switch (response) {
      case SuccessBaseResponse():
        emit(state.copyWith(
          examDetailsState: state.examDetailsState.copyWith(
            isLoading: false,
            data: response.data,
            clearError: true,
          ),
        ));

      case ErrorBaseResponse():
        emit(state.copyWith(
          examDetailsState: state.examDetailsState.copyWith(
            isLoading: false,
            errMsg: response.errMessage,
            clearData: true,
          ),
        ));
    }
  }
}
