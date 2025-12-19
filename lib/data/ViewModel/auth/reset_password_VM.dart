import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:thriftly/data/repositories/auth_repository.dart';

class ResetPasswordVM extends GetxController {
  final AuthRepo _repo = AuthRepo();

  var isLoading = false.obs;

  Future<void> resetPassword(String email) async {
    isLoading.value = true;

    try {
      await _repo.resetPassword(email);
      print("Password reset email sent to: $email");
      Get.snackbar(
        "Success",
        "Password reset link has been sent to your email",
      );
    } catch (e) {
      print("Reset Password Error: $e");
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
