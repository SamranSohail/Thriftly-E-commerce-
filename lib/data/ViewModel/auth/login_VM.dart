import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:thriftly/data/repositories/auth_repository.dart';

class LoginVM extends GetxController {
  AuthRepo authRepo = Get.find();

  var isLoading = false.obs;
  var isPasswordHidden = true.obs;

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  Future<void> login(String email, String password) async {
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
      Get.snackbar("Weak Password", "Password must be at least 6 characters long");
      return;
    }

    try {
      isLoading.value = true;
      await authRepo.login(email, password);
      isLoading.value = false;

      Get.toNamed('/home');
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      Get.snackbar('Login Failed', e.message ?? 'Something went wrong');
    }
  }
}