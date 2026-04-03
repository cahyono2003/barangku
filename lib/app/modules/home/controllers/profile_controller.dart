import 'package:barang_ku/app/modules/login/controllers/auth_controller.dart';
import 'package:barang_ku/app/modules/home/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/profile_model.dart';

class ProfileController extends GetxController {
  final profile = Rxn<ProfileUser>();
  final settings = Rxn<AppSettings>();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadProfileFromFirestore();
    _loadSettings();
  }

  void _loadSettings() {
    settings.value = AppSettings(
      notifikasiLowStock: true,
      appVersion: '1.0.0',
      hasUpdate: false,
    );
  }

  Future<void> _loadProfileFromFirestore() async {
    isLoading.value = true;
    try {
      // Ambil email dari AuthController (mode dummy).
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
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshProfile() async {
    await _loadProfileFromFirestore();
  }

  Future<void> updateProfileFirestore({
    required String namaPemilik,
    required String namaToko,
    required String alamat,
    required String nomorHP,
    required String email,
  }) async {
    isLoading.value = true;
    try {
      // Mode dummy: hanya update state lokal.
      updateProfile(
        namaPemilik: namaPemilik,
        namaToko: namaToko,
        alamat: alamat,
        nomorHP: nomorHP,
        email: email,
      );

      // Sinkronkan juga ke HomeController supaya dashboard ikut ter-update
      if (Get.isRegistered<HomeController>()) {
        final home = Get.find<HomeController>();
        final current = profile.value;
        if (current != null) {
          home.profile.value = current;
        }
      }

      Get.snackbar(
        'Sukses',
        'Profil berhasil diperbarui (dummy)',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void updateProfile({
    String? namaPemilik,
    String? namaToko,
    String? alamat,
    String? nomorHP,
    String? email,
  }) {
    if (profile.value != null) {
      profile.value = ProfileUser(
        namaPemilik: namaPemilik ?? profile.value!.namaPemilik,
        namaToko: namaToko ?? profile.value!.namaToko,
        alamat: alamat ?? profile.value!.alamat,
        nomorHP: nomorHP ?? profile.value!.nomorHP,
        email: email ?? profile.value!.email,
        fotoProfile: profile.value!.fotoProfile,
        lastLogin: profile.value!.lastLogin,
        totalTransaksiBulanIni: profile.value!.totalTransaksiBulanIni,
        jumlahBarangDikelola: profile.value!.jumlahBarangDikelola,
      );
    }
  }

  void toggleNotifikasiLowStock() {
    if (settings.value != null) {
      settings.value = AppSettings(
        notifikasiLowStock: !settings.value!.notifikasiLowStock,
        appVersion: settings.value!.appVersion,
        hasUpdate: settings.value!.hasUpdate,
      );
    }
  }

  void uploadFotoProfile() {
    // Mode dummy: tidak ada upload foto.
    Get.snackbar(
      'Info',
      'Mode dummy: upload foto profil dinonaktifkan.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> _pickAndUpload() async {
    // Mode dummy: tidak ada proses pick & upload.
  }

  void gantiPassword() {
    Get.dialog(
      AlertDialog(
        title: const Text('Ganti Password'),
        content: const Text('Fitur ganti password akan segera tersedia'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void editProfile() {
    final current = profile.value;
    if (current == null) return;

    final namaC = TextEditingController(text: current.namaPemilik);
    final tokoC = TextEditingController(text: current.namaToko);
    final alamatC = TextEditingController(text: current.alamat);
    final hpC = TextEditingController(text: current.nomorHP);

    Get.dialog(
      AlertDialog(
        title: const Text('Edit Profil'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namaC,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'Nama Pemilik'),
              ),
              TextField(
                controller: tokoC,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'Nama Toko/Gudang'),
              ),
              TextField(
                controller: alamatC,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(labelText: 'Alamat'),
              ),
              TextField(
                controller: hpC,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Nomor HP'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              final nama = namaC.text.trim();
              final toko = tokoC.text.trim();
              final alamat = alamatC.text.trim();
              final hp = hpC.text.trim();

              if (nama.isEmpty) {
                Get.snackbar(
                  'Validasi',
                  'Nama pemilik wajib diisi',
                  snackPosition: SnackPosition.BOTTOM,
                );
                return;
              }

              Get.back();
              await updateProfileFirestore(
                namaPemilik: nama,
                namaToko: toko,
                alamat: alamat,
                nomorHP: hp,
                email: current.email,
              );
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
      barrierDismissible: false,
    );
  }

  void keluarLogin() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                backgroundColor: const Color(0x1AFF4444),
                radius: 32,
                child: const Icon(
                  Icons.logout_rounded,
                  color: Color(0xFFEF4444),
                  size: 36,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Keluar Akun?',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Color(0xFF1A1D2E),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'Apakah Anda yakin ingin keluar dari akun ini? Anda akan kembali ke halaman login.',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF667085),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF6366F1),
                        side: const BorderSide(color: Color(0xFF6366F1)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Get.back(),
                      child: const Text(
                        'Batal',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEF4444),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        Get.back();
                        Get.find<AuthController>().logout();
                      },
                      child: const Text(
                        'Keluar',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }
}
