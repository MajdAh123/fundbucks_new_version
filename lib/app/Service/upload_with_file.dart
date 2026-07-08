import 'package:dio/dio.dart';
import 'package:fundbucks/app/data/data.dart';
import 'package:fundbucks/app/utils/endpoints.dart';

class UploadWithFile {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: EndPoints.getEndApiPoint(),
      headers: {
        'Authorization': 'Bearer ${PresistentData().getAuthToken() ?? ''}',
      },
    ),
  );

  static Future<Response> upload({
    required String endpoint,
    required FormData body,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: body,
        options: Options(headers: {
          'Authorization': 'Bearer ${PresistentData().getAuthToken() ?? ''}',
          'Content-Type': 'multipart/form-data',
        }),
      );
      return response;
    } on DioException catch (e) {
      return Response(
        requestOptions: e.requestOptions,
        statusCode: e.response?.statusCode ?? 500,
        statusMessage: e.message,
        data: e.response?.data ?? {'error': 'Something went wrong'},
      );
    }
  }
}
