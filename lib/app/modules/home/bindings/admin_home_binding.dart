import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../controllers/profile_controller.dart';

class AdminHomeBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<HomeController>()) {
      Get.lazyPut<HomeController>(() => HomeController());
    }
    if (!Get.isRegistered<ProfileController>()) {
      // Pastikan ProfileController tetap ada meskipun route ADMIN_HOME dibuang saat logout.
      Get.put(ProfileController(), permanent: true);
    }
  }
}
