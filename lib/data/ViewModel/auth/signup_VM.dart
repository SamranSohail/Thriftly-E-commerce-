import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:thriftly/data/repositories/auth_repository.dart';

class SignUpVM extends GetxController {
  final AuthRepo authRepo = Get.find<AuthRepo>();

  var isLoading = false.obs;

  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;

  void togglePassword() => isPasswordHidden.value = !isPasswordHidden.value;
  void toggleConfirmPassword() =>
      isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;

  Future<void> signUp(
      String email, String password, String confirmPassword) async {
    if (email.isEmpty) {
      Get.snackbar("Error", "Email cannot be empty");
      return;
    }
    if (!GetUtils.isEmail(email)) {
      Get.snackbar("Invalid Email", "Please enter a valid email address");
      return;
    }
    if (password.isEmpty) {
      Get.snackbar("Error", "Password cannot be empty");
      return;
    }
    if (password.length < 6) {
      Get.snackbar(
          "Weak Password", "Password must be at least 6 characters long");
      return;
    }
    if (password != confirmPassword) {
      Get.snackbar("Error", "Passwords do not match");
      return;
    }

    try {
      isLoading.value = true;

      await authRepo.signUp(email, password);

      isLoading.value = false;

      Get.toNamed('/accountSuccess');
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      Get.snackbar('Signup Failed', e.message ?? 'Something went wrong');
    }
  }
}
