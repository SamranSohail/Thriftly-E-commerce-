import 'package:get/get.dart';
import 'package:thriftly/data/ViewModel/auth/signup_VM.dart';
import 'package:thriftly/data/repositories/auth_repository.dart';

class SignUpBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthRepo());
    Get.put(SignUpVM());
  }
}
