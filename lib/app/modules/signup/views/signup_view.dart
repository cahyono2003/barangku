import 'package:barang_ku/app/modules/login/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../controllers/signup_controller.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    final authcontroller = Get.find<AuthController>();

    // Tambahkan obs loading untuk menampilkan loading dialog selama proses pendaftaran
    final RxBool isLoading = false.obs;

    Future<void> handleRegister() async {
      // Tampilkan dialog loading custom
      isLoading.value = true;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => Center(
          child: _CustomLoadingDialog(primaryColor: primaryColor),
        ),
      );
      try {
        // 'register' is a void function, so don't 'await' it.
        authcontroller.register(
          controller.namaLengkapController.text,
          controller.namaTokoController.text,
          controller.alamatTokoController.text,
          controller.noHpController.text,
          controller.emailController.text,
          controller.passwordController.text,
          controller.confirmPasswordController.text,
        );
      } finally {
        // Pastikan dialog loading di-close setelah register selesai, baik berhasil maupun gagal
        if (Get.isDialogOpen ?? false) {
          Get.back(); // Tutup dialog loading
        }
        isLoading.value = false;
      }
    }

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 64),

              // Card Form Register
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: const Icon(
                            Icons.arrow_back_rounded,
                            color: Color(0xFF1A1D2E),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            'Daftar Akun',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF1A1D2E),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Nama lengkap
                    _buildLabel(theme, 'Nama Lengkap'),
                    const SizedBox(height: 8),
                    TextField(
                      controller: controller.namaLengkapController,
                      textCapitalization: TextCapitalization.words,
                      decoration: _buildInputDecoration(
                        theme,
                        primaryColor,
                        hint: 'Masukkan nama lengkap',
                        icon: Icons.person_outline_rounded,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Nama Toko/Gudang
                    _buildLabel(theme, 'Nama Toko / Gudang'),
                    const SizedBox(height: 8),
                    TextField(
                      controller: controller.namaTokoController,
                      textCapitalization: TextCapitalization.words,
                      decoration: _buildInputDecoration(
                        theme,
                        primaryColor,
                        hint: 'Masukkan nama toko atau gudang',
                        icon: Icons.storefront_outlined,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Alamat Toko/Gudang
                    _buildLabel(theme, 'Alamat Toko / Gudang'),
                    const SizedBox(height: 8),
                    TextField(
                      controller: controller.alamatTokoController,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: _buildInputDecoration(
                        theme,
                        primaryColor,
                        hint: 'Masukkan alamat toko atau gudang',
                        icon: Icons.location_on_outlined,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Nomor HP
                    _buildLabel(theme, 'Nomor HP'),
                    const SizedBox(height: 8),
                    TextField(
                      controller: controller.noHpController,
                      keyboardType: TextInputType.phone,
                      decoration: _buildInputDecoration(
                        theme,
                        primaryColor,
                        hint: 'Masukkan nomor HP',
                        icon: Icons.phone_outlined,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Email
                    _buildLabel(theme, 'Email'),
                    const SizedBox(height: 8),
                    TextField(
                      controller: controller.emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: _buildInputDecoration(
                        theme,
                        primaryColor,
                        hint: 'contoh@email.com',
                        icon: Icons.email_outlined,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Kata sandi
                    _buildLabel(theme, 'Kata Sandi'),
                    const SizedBox(height: 8),
                    Obx(() => TextField(
                          controller: controller.passwordController,
                          obscureText: controller.obscurePassword.value,
                          decoration: _buildInputDecoration(
                            theme,
                            primaryColor,
                            hint: 'Min. 6 karakter',
                            icon: Icons.lock_outline_rounded,
                            suffixIcon: IconButton(
                              icon: Icon(
                                controller.obscurePassword.value
                                    ? Icons.visibility_off_rounded
                                    : Icons.visibility_rounded,
                                color: Colors.grey.shade600,
                                size: 22,
                              ),
                              onPressed: () =>
                                  controller.toggleObscurePassword(),
                            ),
                          ),
                        )),

                    const SizedBox(height: 20),

                    // Konfirmasi kata sandi
                    _buildLabel(theme, 'Konfirmasi Kata Sandi'),
                    const SizedBox(height: 8),
                    Obx(() => TextField(
                          controller: controller.confirmPasswordController,
                          obscureText: controller.obscureConfirmPassword.value,
                          decoration: _buildInputDecoration(
                            theme,
                            primaryColor,
                            hint: 'Ulangi kata sandi',
                            icon: Icons.lock_outline_rounded,
                            suffixIcon: IconButton(
                              icon: Icon(
                                controller.obscureConfirmPassword.value
                                    ? Icons.visibility_off_rounded
                                    : Icons.visibility_rounded,
                                color: Colors.grey.shade600,
                                size: 22,
                              ),
                              onPressed: () =>
                                  controller.toggleObscureConfirmPassword(),
                            ),
                          ),
                        )),

                    const SizedBox(height: 28),

                    // Tombol Daftar
                    Obx(
                      () => SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: FilledButton(
                          onPressed: isLoading.value
                              ? null
                              : () {
                                  handleRegister();
                                },
                          style: FilledButton.styleFrom(
                            backgroundColor: isLoading.value
                                ? Colors.grey.shade400
                                : primaryColor,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: isLoading.value
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 3,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    const Text(
                                      'Mendaftarkan...',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    )
                                  ],
                                )
                              : const Text(
                                  'Daftar',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Sudah punya akun
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Sudah punya akun? ',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey.shade600,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.offAllNamed(Routes.LOGIN);
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    child: Text(
                      'Masuk',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(ThemeData theme, String text) {
    return Text(
      text,
      style: theme.textTheme.bodyMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: const Color(0xFF1A1D2E),
      ),
    );
  }

  InputDecoration _buildInputDecoration(
    ThemeData theme,
    Color primaryColor, {
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(
        icon,
        color: Colors.grey.shade600,
        size: 22,
      ),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.grey.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Colors.grey.shade200,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: primaryColor,
          width: 2,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
    );
  }
}

/// Widget custom loading dialog
class _CustomLoadingDialog extends StatelessWidget {
  final Color primaryColor;

  const _CustomLoadingDialog({required this.primaryColor});
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withOpacity(0.15),
      child: Center(
        child: Container(
          width: 220,
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.10),
                blurRadius: 16,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Animated spinning icon
              SizedBox(
                height: 48,
                width: 48,
                child: CircularProgressIndicator(
                  color: primaryColor,
                  strokeWidth: 4,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Sedang mendaftarkan akun...',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1A1D2E),
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                'Mohon tunggu sebentar.\nProses pendaftaran sedang berlangsung.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade600,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
