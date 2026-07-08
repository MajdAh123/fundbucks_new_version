import 'package:fundbucks/app/data/base_get_connect.dart';
import 'package:fundbucks/app/data/data.dart';
import 'package:fundbucks/app/modules/home/controllers/home_controller.dart';
import 'package:fundbucks/app/utils/endpoints.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/request/request.dart';

class AccountPageProvider extends BaseGetConnect {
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

  Future<Response> getStocks() => get(EndPoints.stocks);
  Future<Response> updateActivePlan(body) => post(EndPoints.activePlane, body);
  Future<Response> getHomePageData(type, {int plan_id = 0}) {
    if (plan_id == 0) {
      return get(EndPoints.homePageData + '?type=$type&plan_id=${Get.find<HomeController>().getActivePlan_id()}');
    } else {
      return get(EndPoints.homePageData + '?type=$type&plan_id=$plan_id');
    }
  }
}
