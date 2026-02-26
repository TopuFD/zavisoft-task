import 'dart:developer';

import 'package:get/get.dart';
import 'package:task/features/auth/data/auth_repository.dart';
import 'package:task/features/auth/presentation/screens/auth_screen.dart';
import 'package:task/features/home/presentation/pages/home_page.dart';

class AuthController extends GetxController {
  final authRepo = AuthRepository();

  var isLoading = false.obs;
  var token = "".obs;
  var errorMessage = "".obs;

  //=================================================== login
  Future<void> login({
    required String username,
    required String password,
  }) async {
    try {
      isLoading(true);
      errorMessage.value = "";

      final t = await authRepo.login(username: username, password: password);



      Get.snackbar(
        "Success",
        "Login Successful!",
        snackPosition: SnackPosition.TOP,
      );
      Get.to(HomePage());

      token.value = t;
    } catch (e) {
      isLoading(false);
      errorMessage.value = e.toString();
    } finally {
      isLoading(false);
    }
  }




  //=================================================== signup

  Future<void> createUser({
    required int id,
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      isLoading(true);
      errorMessage.value = "";

      final data = await authRepo.createUser(
        id: id,
        username: username,
        email: email,
        password: password,
      );
      log("signupdata=============${data.entries}");
      Get.snackbar(
        "Success",
        "Signup Successful!",
        snackPosition: SnackPosition.TOP,
      );

      Get.off(AuthScreen());
    } catch (e) {
      isLoading(false);
      errorMessage.value = e.toString();
    } finally {
      isLoading(false);
    }
  }

  bool get isLoggedIn => token.isNotEmpty;

//=================================================get single user

  var userData = <String, dynamic>{}.obs;
    Future<void> fetchUser(int id) async {
    try {
      isLoading(true);
      errorMessage.value = "";

      final data = await authRepo.getUserById(id);
      log("data========$data");

      userData.value = data;
      isLoading(false);
    } catch (e) {
      isLoading(false);
      log("error========$e");
      errorMessage.value = e.toString();
    }
  }
}
