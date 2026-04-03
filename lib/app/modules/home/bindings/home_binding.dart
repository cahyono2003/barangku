import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../controllers/stock_controller.dart';
import '../controllers/report_controller.dart';
import '../controllers/profile_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // HomeController sudah di-put di main.dart, jadi skip di sini
    // Tapi tetap cek untuk safety
    if (!Get.isRegistered<HomeController>()) {
      Get.put(HomeController());
    }
    if (!Get.isRegistered<StockController>()) {
      Get.lazyPut<StockController>(() => StockController());
    }
    if (!Get.isRegistered<ReportController>()) {
      Get.lazyPut<ReportController>(() => ReportController());
    }
    if (!Get.isRegistered<ProfileController>()) {
      // Pastikan ProfileController tetap ada meskipun route HOME dibuang saat logout.
      Get.put(ProfileController(), permanent: true);
    }
  }
}
