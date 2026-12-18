
import 'package:exam_app/config/base_response/base_response.dart';

Future<BaseResponse<T>> safeCall<T>(
  Future<T> Function() apiCall,
) async {
  try {
    final response = await apiCall();

    return SuccessBaseResponse<T>(
      data: response,
    );
  } catch (error) {
    return ErrorBaseResponse<T>(
      errorObj: error,
    );
  }
}
