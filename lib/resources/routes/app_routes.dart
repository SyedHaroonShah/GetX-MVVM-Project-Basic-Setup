import 'package:get/get.dart';
import 'package:getxmvvm/resources/routes/routes_name.dart';
import 'package:getxmvvm/view/home/home_view.dart';
import 'package:getxmvvm/view/login/login_view.dart';
import 'package:getxmvvm/view/signup/signup_view.dart';
import 'package:getxmvvm/view/splash_screen.dart';

class AppRoutes {
  static appRoutes() => [
    GetPage(
      name: RoutesName.splashScreen,
      page: () => SplashScreen(),
      transition: Transition.leftToRightWithFade,
      transitionDuration: Duration(milliseconds: 250),
    ),
    GetPage(
      name: RoutesName.loginView,
      page: () => LoginView(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: Duration(milliseconds: 250),
    ),
    GetPage(
      name: RoutesName.signupView,
      page: () => SignupView(),
      transition: Transition.leftToRightWithFade,
      transitionDuration: Duration(milliseconds: 250),
    ),
    GetPage(
      name: RoutesName.homeView,
      page: () => HomeView(),
      transition: Transition.leftToRightWithFade,
      transitionDuration: Duration(milliseconds: 250),
    ),
  ];
}
