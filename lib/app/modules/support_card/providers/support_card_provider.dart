import 'package:fundbucks/app/data/base_get_connect.dart';
import 'package:fundbucks/app/utils/endpoints.dart';
import 'package:get/get.dart';

class SupportCardProvider extends BaseGetConnect {
  @override
  void onInit() {
    super.onInit();
  }

  Future<Response> getSupportCards() => get(EndPoints.supportCards);
}
