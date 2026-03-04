import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxmvvm/resources/components/round_button.dart';
import 'package:getxmvvm/resources/components/text_form_field_widget.dart';
import 'package:getxmvvm/resources/routes/routes_name.dart';
import 'package:getxmvvm/view_models/controllers/signup/signup_view_model.dart';

import '../../view_models/controllers/login/login_view_model.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  final SignupViewModel signupViewModel = Get.put(SignupViewModel());
  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Signup"), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(8),
          child: Column(
            children: [
              Form(
                key: _formkey,
                child: Column(
                  children: [
                    TextFormFieldWidget(
                      controller: signupViewModel.fullnameController.value,
                      currentFocus: signupViewModel.fullnameFocusNode.value,
                      nextFocus: signupViewModel.emailFocusNode.value,
                      keyboardType: TextInputType.name,
                      hintText: "Fullname",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter fullname";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormFieldWidget(
                      controller: signupViewModel.emailController.value,
                      currentFocus: signupViewModel.emailFocusNode.value,
                      nextFocus: signupViewModel.passwordFocusNode.value,
                      keyboardType: TextInputType.emailAddress,
                      hintText: "Email",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter email";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormFieldWidget(
                      controller: signupViewModel.passwordController.value,
                      currentFocus: signupViewModel.passwordFocusNode.value,
                      keyboardType: TextInputType.text,
                      hintText: "Password",
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter Password";
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Obx(() {
                return RoundButton(
                  title: "Sign up",
                  loading: signupViewModel.loading.value,
                  onPress: () {
                    if (_formkey.currentState!.validate()) {
                      signupViewModel.signup();
                    }
                  },
                  width: 200,
                );
              }),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Get.toNamed(RoutesName.loginView);
                },
                child: Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
