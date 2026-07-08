import 'package:fundbucks/app/Service/upload_with_file.dart';
import 'package:fundbucks/app/data/base_get_connect.dart';
import 'package:fundbucks/app/data/data.dart';
import 'package:fundbucks/app/utils/endpoints.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/request/request.dart';
import 'package:dio/dio.dart' as dio;

class UserProvider extends BaseGetConnect {
  @override
  void onInit() {
    super.onInit();
    final presistentData = PresistentData();
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.addAuthenticator((Request request) {
      String authToken = presistentData.getAuthToken() ?? '';
      var headers = {'Authorization': "Bearer $authToken"};
      request.headers.addAll(headers);
      return request;
    });
  }

  // Future<Response> updateUser(body) => post(EndPoints.updateUser, body);
  
  Future<dio.Response> updateUser(dio.FormData body) {
  return UploadWithFile.upload(
    endpoint: EndPoints.updateUser,
    body: body,
  );
}
  Future<Response> update_tokenUser(body) =>
      post(EndPoints.update_tokenUser, body);
  Future<Response> getCountries() => get(EndPoints.getCountries);
  Future<Response> resetAvatar() => get(EndPoints.resetAvatar);
  Future<Response> deleteAccount(body) => post(EndPoints.deleteAccount, body);
}
