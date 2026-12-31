import 'package:exam_app/features/exams/api/api_client/api_keys.dart';

class AppEndpoints {
  AppEndpoints._();

  static const String baseUrl = 'https://exam.elevateegy.com/api/v1/';
  //Authentication
  static const String signUp = 'auth/signup';
  static const String signIn = 'auth/signin';
  static const String changePassword = 'auth/changePassword';
  static const String deleteMe = 'auth/deleteMe';
  static const String editProfile = 'auth/editProfile';
  static const String logout = 'auth/logout';
  static const String forgetPassword = 'auth/forgotPassword';
  static const String profileData = 'auth/profileData';
  static const String verifyResetCode = 'auth/verifyResetCode';
  static const String resetPassword = 'auth/resetPassword';

  //All Subjects
  static const String getAllSubjects = 'subjects';

  //All Exams
  static const String getAllExams = 'exams';

  // Exam Details
 static const String getExamDetails = 'exams/{examId}';


  //exams
  static const String getExamById = '/exams/{id}';
  static const String getAllQuestionsOnExam = 'questions';
  static const String checkQuestions = 'questions/check';

}