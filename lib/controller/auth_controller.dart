import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../router/app_routes.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  void signup(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      Get.offAllNamed(Routes.home);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);

      Get.offAllNamed(Routes.home);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void logout() {
    _auth.signOut();
    Get.offAllNamed(Routes.login);
  }
}
