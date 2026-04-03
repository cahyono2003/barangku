import 'package:barang_ku/app/routes/app_pages.dart';
import 'package:barang_ku/app/modules/home/controllers/home_controller.dart';
import 'package:barang_ku/app/modules/home/controllers/profile_controller.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  // Mode dummy: tanpa koneksi Firebase.
  final RxBool isLoggedIn = false.obs;
  final RxnString currentEmail = RxnString();

  // Dipakai oleh `LoadingView` (kalau route itu dipakai).
  Stream<bool> get streamAuthStatus => isLoggedIn.stream;

  bool _isAdminEmail(String email) => email.toLowerCase().contains('admin');

  Future<void> login(String email, String password) async {
    final e = email.trim();
    final p = password.trim();

    if (e.isEmpty || p.isEmpty) {
      Get.snackbar(
        'Error',
        'Email dan password wajib diisi (mode dummy).',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoggedIn.value = true;
    currentEmail.value = e;

    final isAdmin = _isAdminEmail(e);
    Get.offAllNamed(isAdmin ? Routes.ADMIN_HOME : Routes.HOME);

    // Pastikan setiap login selalu tampil tab Dashboard (index 0)
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (Get.isRegistered<HomeController>()) {
        Get.find<HomeController>().changePage(0);
      }
    });
  }

  void register(
    String namaLengkap, 
    String namaToko,
    String alamatToko,
    String noHp,
    String email, 
    String password, 
    String repassword) async {
    if (password != repassword) {
      Get.snackbar(
        'Error',
        'Password dan konfirmasi password tidak cocok',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

      Get.offAllNamed(Routes.LOGIN);

      Get.snackbar(
        'Sukses',
        'Signup berhasil (dummy). Silakan login.',
        snackPosition: SnackPosition.BOTTOM,
      );
  }

  void logout() {
    isLoggedIn.value = false;
    currentEmail.value = null;

    if (Get.isRegistered<ProfileController>()) {
      Get.delete<ProfileController>(force: true);
    }
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().changePage(0);
    }

    Get.offAllNamed(Routes.LOGIN);
  }

  // final count = 0.obs;
  // @override
  // void onInit() {
  //   super.onInit();
  // }

  // @override
  // void onReady() {
  //   super.onReady();
  // }

  // @override
  // void onClose() {
  //   super.onClose();
  // }

  // void increment() => count.value++;
}
