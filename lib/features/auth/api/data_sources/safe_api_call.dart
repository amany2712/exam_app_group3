import 'package:exam_app/config/base_response/base_response.dart';
Future<BaseResponse<T>> safeApiCall<T>(Future<T> Function() apiCall) async {
  try {
    final result = await apiCall();
    return SuccessBaseResponse<T>(data: result);
  } catch (e) {
    return ErrorBaseResponse<T>(errorObj: e);
  }
}