import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:getxmvvm/repository/signup_repository/signup_repository.dart';
import 'package:getxmvvm/resources/routes/routes_name.dart';

class SignupViewModel extends GetxController {
  final _signupRepository = SignupRepository();

  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;
  final fullnameController = TextEditingController().obs;

  final emailFocusNode = FocusNode().obs;
  final passwordFocusNode = FocusNode().obs;
  final fullnameFocusNode = FocusNode().obs;

  RxBool loading = false.obs;

  Future<void> signup() async {
    loading.value = true;
    Map<String, dynamic> data = {
      'fullname': fullnameController.value.text,
      'email': emailController.value.text,
      'password': passwordController.value.text,
    };

    try {
      final response = await _signupRepository.signUpWithEmail(data);

      if (response.user != null) {
        Get.snackbar("Success", "Check your email to confirm account");
        Get.toNamed(RoutesName.loginView);
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }

    loading.value = false;
  }
}
