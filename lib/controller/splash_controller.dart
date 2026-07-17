import 'package:get/get.dart';
import 'package:simple/controller/auth_controller.dart';

class SplashController extends GetxController {
  AuthController auth;

  SplashController(this.auth);

  @override
  void onInit() {
    _checkAuth();
    super.onInit();
  }

  void _checkAuth() async {

    }
}
