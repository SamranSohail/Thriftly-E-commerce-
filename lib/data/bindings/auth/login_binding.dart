import 'package:get/get.dart';
import 'package:thriftly/data/ViewModel/auth/login_VM.dart';
import 'package:thriftly/data/repositories/auth_repository.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthRepo());
    Get.put(LoginVM());

  }
}