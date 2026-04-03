import 'package:barang_ku/app/modules/login/controllers/auth_controller.dart';
import 'package:barang_ku/app/modules/home/controllers/home_controller.dart';
import 'package:barang_ku/app/modules/home/bindings/home_binding.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(AuthController(), permanent: true);
  if (!Get.isRegistered<HomeController>()) {
    Get.put(HomeController(), permanent: true);
  }
  HomeBinding().dependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Barang Ku",
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.LOGIN,
      getPages: AppPages.routes,
    );
  }
}
