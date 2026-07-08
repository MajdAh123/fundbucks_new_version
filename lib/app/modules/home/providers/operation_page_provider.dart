import 'package:fundbucks/app/Service/upload_with_file.dart';
import 'package:fundbucks/app/data/base_get_connect.dart';
import 'package:fundbucks/app/data/data.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/request/request.dart';
import 'package:dio/dio.dart' as dio;

class OperationPageProvider extends BaseGetConnect {
  @override
  void onInit() {
    super.onInit();
    final presistentData = PresistentData();

    httpClient.addAuthenticator((Request request) {
      String authToken = presistentData.getAuthToken() ?? '';
      var headers = {'Authorization': "Bearer $authToken"};
      request.headers.addAll(headers);
      return request;
    });
  }

  Future<Response> getGateways() => get(EndPoints.gateways);
  // Future<Response> sendDeposit(body) => post(EndPoints.sendDeposit, body,contentType: 'multipart/form-data',);
  Future<dio.Response> sendDeposit(dio.FormData body) => UploadWithFile.upload(endpoint:  EndPoints.sendDeposit,body: body);
  Future<Response> sendWithdraw(body) => post(EndPoints.sendWithdraw, body);
  Future<Response> getPortfolio() => get(EndPoints.currencies);

  Future<Response> getDepostis() => get(EndPoints.deposits);
  Future<Response> getWithdraws() => get(EndPoints.withdraws);
}
