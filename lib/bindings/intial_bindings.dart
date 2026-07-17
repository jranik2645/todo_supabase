import 'package:get/get.dart';
import 'package:simple/controller/auth_controller.dart';
import 'package:simple/services/auth_services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() async {
    Get.put(Supabase.instance.client);
    Get.put(AuthServices(Get.find()));
    Get.put(AuthController(Get.find()));
  }
}
