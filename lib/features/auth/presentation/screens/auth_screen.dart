import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task/features/auth/presentation/controller/auth_controller.dart';
import 'package:task/features/auth/presentation/screens/signup_screen.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthController());

    final usernameController = TextEditingController(text: "mor_2314");
    final passwordController = TextEditingController(text: "83r5^_");
    GlobalKey<FormState> formkey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Form(
              key: formkey,
              child: Column(
                children: [
                  TextFormField(
                    controller: usernameController,
                    validator: (value) => validator(value),
                    decoration: const InputDecoration(
                      labelText: "Username",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    validator: (value) => validator(value),
                    decoration: const InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Obx(() {
              if (authController.isLoading.value) {
                return const CircularProgressIndicator();
              }
              return SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                   if (formkey.currentState!.validate()) {
                      await authController.login(
                      username: usernameController.text.toString(),
                      password: passwordController.text.toString(),
                    );
                   }
                  },
                  child: const Text("Login"),
                ),
              );
            }),

            const SizedBox(height: 12),

            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Don't Have any Account  ",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  TextSpan(
                    text: "Sign Up",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Get.to(SignupScreen());
                      },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ignore: strict_top_level_inference
  static String? validator(value) {
    if (value.isEmpty) {
      return "This field is required";
    } else {
      return null;
    }
  }
}
