import 'package:fundbucks/app/data/base_get_connect.dart';
import 'package:fundbucks/app/data/presistent/presistent_data.dart';
import 'package:fundbucks/app/utils/endpoints.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/request/request.dart';

class MarketingProvider extends BaseGetConnect {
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

  Future<Response> getRefferal() {
    return get(EndPoints.referral_system);
  }
  Future<Response> sendDepoIntoCurrentWallet(body)=>post(EndPoints.deposit_commission, body);
  Future<Response> sendWithdrawRequest(body)=>post(EndPoints.withdraw_commission, body);
}
