class AppEndpoints {
  AppEndpoints._();

  static const String baseUrl = 'https://exam.elevateegy.com/api/v1/';
  //Authentication
  //https://exam.elevateegy.com/api/v1/auth/signin
  static const String auth = 'auth';
  static const String signUp = 'signup';
  static const String signIn = 'auth/signin';
  static const String changePassword = 'changePassword';
  static const String deleteMe = 'deleteMe';
  static const String editProfile = 'editProfile';
  static const String logout = 'logout';
  static const String forgotPassword = 'forgotPassword';
  static const String profileData = 'profileData';
  static const String verifyResetCode = 'verifyResetCode';
  static const String resetPassword = 'resetPassword';

}