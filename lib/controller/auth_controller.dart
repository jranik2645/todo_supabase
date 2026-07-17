import 'package:get/get.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {
  AuthController auth;

  AuthController(this.auth);
  signin(String email, String password) async {
    try {
      bool loggedIn = await auth.signin(email, password);

      if (loggedIn) {
        Get.offAllNamed('/home');
      }
    } on AuthApiException catch (e) {
      Get.snackbar('Sorry', e.message);
    } catch (e) {
      Get.snackbar('Sorry', e.toString());
    }
  }

  signup(String email, String password) async {
    try {
      bool loggedIn = await auth.signup(email, password);

      if (loggedIn) {
        Get.offAllNamed('/home');
      }
    } on AuthApiException catch (e) {
      Get.snackbar('Sorry', e.message);
    } catch (e) {
      Get.snackbar('Sorry', e.toString());
    }
  }

  signout() async {
    try {
      bool loggedIn = await auth.signout();

      if (loggedIn) {
        Get.offAllNamed('/signIn');
      }
    } on AuthApiException catch (e) {
      Get.snackbar('Sorry', e.message);
    } catch (e) {
      Get.snackbar('Sorry', e.toString());
    }
  }
}
