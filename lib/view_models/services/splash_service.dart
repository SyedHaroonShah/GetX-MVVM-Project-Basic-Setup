import 'dart:async';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:getxmvvm/resources/routes/routes_name.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SplashService {
  Future<void> isLogin() async {
    await Future.delayed(const Duration(seconds: 3));

    final session = Supabase.instance.client.auth.currentSession;

    if (session != null) {
      Get.offAllNamed(RoutesName.homeView);
    } else {
      Get.offAllNamed(RoutesName.loginView);
    }
  }
}
