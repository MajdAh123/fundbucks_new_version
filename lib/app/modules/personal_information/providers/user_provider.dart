import 'package:fundbucks/app/Service/upload_with_file.dart';
import 'package:fundbucks/app/data/base_get_connect.dart';
import 'package:fundbucks/app/utils/utils.dart';
import 'package:get/get.dart';
 import 'package:dio/dio.dart' as dio;
 
class UserPersonalProvider extends BaseGetConnect {
  @override
  void onInit() {
    super.onInit();
  }

  // Here we will send the user data to create a new user model in API
  // Future<User> createUser(User user) {

  // Future<Response> postUser(body) => post(EndPoints.create, body);

 

Future<dio.Response> postUser(dio.FormData body) {
  return UploadWithFile.upload(
    endpoint: EndPoints.create,
    body: body,
  );
}



}
