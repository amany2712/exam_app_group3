import 'package:exam_app/features/exams/api/api_client/api_keys.dart';

class AppEndpoints {
  AppEndpoints._();

  static const String baseUrl = 'https://exam.elevateegy.com/api/v1/';
  //Authentication
  static const String auth = 'auth';
  static const String signUp = 'signup';
  static const String signIn = 'signin';
  static const String changePassword = 'changePassword';
  static const String deleteMe = 'deleteMe';
  static const String editProfile = 'editProfile';
  static const String logout = 'logout';
  static const String forgotPassword = 'forgotPassword';
  static const String profileData = 'profileData';
  static const String verifyResetCode = 'verifyResetCode';
  static const String resetPassword = 'resetPassword';


  //exams
  static const String getExamById = '/exams/{id}';
  static const String getAllQuestionsOnExam = 'questions';
  static const String checkQuestions = 'questions/check';

}