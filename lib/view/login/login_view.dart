import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxmvvm/resources/components/round_button.dart';
import 'package:getxmvvm/resources/components/text_form_field_widget.dart';

import '../../resources/routes/routes_name.dart';
import '../../view_models/controllers/login/login_view_model.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final LoginViewModel loginViewModel = Get.put(LoginViewModel());
  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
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
                      controller: loginViewModel.emailController.value,
                      currentFocus: loginViewModel.emailFocusNode.value,
                      nextFocus: loginViewModel.passwordFocusNode.value,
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
                      controller: loginViewModel.passwordController.value,
                      currentFocus: loginViewModel.passwordFocusNode.value,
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
                  title: "Login",
                  loading: loginViewModel.loading.value,
                  onPress: () {
                    if (_formkey.currentState!.validate()) {
                      loginViewModel.login();
                    }
                  },
                  width: 200,
                );
              }),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Get.toNamed(RoutesName.signupView);
                },
                child: Text("Signup"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
