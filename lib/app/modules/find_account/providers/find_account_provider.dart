import 'package:fundbucks/app/data/base_get_connect.dart';
import 'package:fundbucks/app/utils/endpoints.dart';
import 'package:get/get.dart';

class FindAccountProvider extends BaseGetConnect {
  @override
  void onInit() {
    super.onInit();
  }

  Future<Response> findAccount(body) => post(EndPoints.findAccount, body);
}
