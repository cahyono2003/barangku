import 'package:get/get.dart';

import '../controllers/signup_controller.dart';

class SignupBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<SignupController>()) {
      Get.put(SignupController(), permanent: false);
    }
  }
}
