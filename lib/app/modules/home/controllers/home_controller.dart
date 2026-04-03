import 'package:barang_ku/app/modules/home/models/profile_model.dart';
import 'package:get/get.dart';

import 'package:barang_ku/app/modules/login/controllers/auth_controller.dart';

class HomeController extends GetxController {
  final currentIndex = 0.obs;
  final profile = Rxn<ProfileUser>();
  final settings = Rxn<AppSettings>();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    currentIndex.value = 0; // Setiap login/buka home selalu mulai dari Dashboard
    _loadProfileDummy();
  }

  void _loadProfileDummy() {
    final auth = Get.isRegistered<AuthController>() ? Get.find<AuthController>() : null;
    final email = auth?.currentEmail.value ?? 'user@dummy.com';
    final isAdmin = email.toLowerCase().contains('admin');

    profile.value = ProfileUser(
      namaPemilik: isAdmin ? 'Admin Dummy' : 'User Dummy',
      namaToko: isAdmin ? 'Admin Store' : 'Toko Dummy',
      alamat: isAdmin ? 'Jl. Admin No. 1' : 'Jl. Dummy No. 1',
      nomorHP: '0812-0000-0000',
      email: email,
      fotoProfile: null,
      lastLogin: DateTime.now(),
      totalTransaksiBulanIni: isAdmin ? 98 : 42,
      jumlahBarangDikelola: isAdmin ? 520 : 180,
    );
  }

  void changePage(int index) {
    currentIndex.value = index;
  }
}