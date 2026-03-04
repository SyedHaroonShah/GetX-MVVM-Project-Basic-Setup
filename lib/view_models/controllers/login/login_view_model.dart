import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:getxmvvm/repository/login_repository/login_repository.dart';

import '../../../resources/routes/routes_name.dart';

class LoginViewModel extends GetxController {
  final LoginRepository _loginRepository = LoginRepository();

  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;
  final emailFocusNode = FocusNode().obs;
  final passwordFocusNode = FocusNode().obs;

  RxBool loading = false.obs;

  Future<void> login() async {
    loading.value = true;
    Map<String, dynamic> data = {
      'email': emailController.value.text,
      'password': passwordController.value.text,
    };

    try {
      final response = await _loginRepository.loginWithPassword(data);

      if (response.user != null) {
        Get.snackbar("Success", "Login successful");

        Get.offAllNamed(RoutesName.homeView);
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }

    loading.value = false;
  }
}
