import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/utils.dart';
import '../../view_models/controllers/login/login_view_model.dart';

class TextFormFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode currentFocus;
  final FocusNode? nextFocus;
  final String hintText;
  final TextInputType keyboardType;
  final bool obscureText;
  final String? Function(String?)? validator;

  const TextFormFieldWidget({
    super.key,
    required this.controller,
    required this.currentFocus,
    this.nextFocus,
    required this.hintText,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        controller: controller,
        focusNode: currentFocus,
        keyboardType: keyboardType,
        obscureText: obscureText,
        validator: validator,
        onFieldSubmitted: (value) {
          if (nextFocus != null) {
            FocusScope.of(context).requestFocus(nextFocus);
          } else {
            currentFocus.unfocus();
          }
        },
        decoration: InputDecoration(
          hintText: hintText,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}

// Padding(
// padding: const EdgeInsetsGeometry.all(8),
// child: TextFormField(
// controller: loginViewModel.emailController.value,
// focusNode: loginViewModel.emailFocusNode.value,
//
// validator: (value) {
// if (value!.isEmpty) {
// Get.snackbar("Email", "PLease Enter Email", colorText: Colors.red);
// }
// return null;
// },
// onFieldSubmitted: (value) {
// Utils.fieldFocusChange(
// context,
// loginViewModel.emailFocusNode.value,
// loginViewModel.passwordFocusNode.value,
// );
// },
//
// decoration: const InputDecoration(
// hintText: 'Email',
// border: OutlineInputBorder(),
// ),
// ),
// );
