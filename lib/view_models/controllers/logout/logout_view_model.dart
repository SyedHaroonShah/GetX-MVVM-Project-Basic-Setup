import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:getxmvvm/repository/logout_repository/logout_repository.dart';

import '../../../resources/routes/routes_name.dart';

class LogoutViewModel {
  final LogoutRepository _logoutRepository = LogoutRepository();

  Future<void> logOut() async {
    try {
      await _logoutRepository.logOut();

      Get.snackbar("Success", "Logout successful");

      Get.offAllNamed(RoutesName.loginView);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
