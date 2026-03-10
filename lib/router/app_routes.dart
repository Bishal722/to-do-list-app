import 'package:get/get.dart';
import '../views/login_screen.dart';
import '../views/signup_screen.dart';
import '../views/home_screen.dart';

class Routes {
  static const login = "/";
  static const signup = "/signup";
  static const home = "/home";
}

class AppRoutes {
  static final routes = [
    GetPage(name: Routes.login, page: () => LoginScreen()),
    GetPage(name: Routes.signup, page: () => SignupScreen()),
    GetPage(name: Routes.home, page: () => HomeScreen()),
  ];
}
