import 'package:get/get.dart';
import '../../ViewModel/auth/reset_password_VM.dart';

class ResetPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ResetPasswordVM>(() => ResetPasswordVM());
  }
}
