import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:thriftly/data/ViewModel/auth/login_VM.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the LoginVM controller
    final loginVM = Get.find<LoginVM>();

    // TextEditingControllers
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Welcome Back",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Email Field
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 20),

            // Password Field with toggle
            Obx(() => TextField(
              controller: passwordController,
              obscureText: loginVM.isPasswordHidden.value,
              decoration: InputDecoration(
                labelText: "Password",
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.lock),
                suffixIcon: IconButton(
                  icon: Icon(loginVM.isPasswordHidden.value
                      ? Icons.visibility_off
                      : Icons.visibility),
                  onPressed: loginVM.togglePassword,
                ),
              ),
            )),
            const SizedBox(height: 20),

            // Login Button
            Obx(() => SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: loginVM.isLoading.value
                    ? null
                    : () {
                  loginVM.login(
                    emailController.text.trim(),
                    passwordController.text.trim(),
                  );
                },
                child: loginVM.isLoading.value
                    ? const CircularProgressIndicator(
                  color: Colors.white,
                )
                    : const Text("Login", style: TextStyle(fontSize: 18)),
              ),
            )),

            const SizedBox(height: 20),

            // Forgot Password
            TextButton(
              onPressed: () {
                Get.toNamed('/forgot');
              },
              child: const Text("Forgot Password?"),
            ),

            // Signup Link
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account? "),
                TextButton(
                  onPressed: () {
                    Get.toNamed('/signup');
                  },
                  child: const Text("Sign Up"),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
