class ExamRequestParams <T>{
  final String token;
  final T request;
  ExamRequestParams({required this.token, required this.request});
}