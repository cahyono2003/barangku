import 'package:barang_ku/app/modules/login/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    // Pastikan AuthController sudah tersedia
    if (!Get.isRegistered<AuthController>()) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final authController = Get.find<AuthController>();
    return StreamBuilder<bool>(
      stream: authController.streamAuthStatus,
      builder: (context, snapshot) {
        // Auth belum siap: tampilkan loading
        if (snapshot.connectionState != ConnectionState.active) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // Auth siap: redirect ke HOME jika sudah login, LOGIN jika belum
        final loggedIn = snapshot.data ?? false;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (loggedIn) {
            // Sudah login - redirect ke HOME
            Get.offAllNamed(Routes.HOME);
          } else {
            // Belum login - redirect ke LOGIN
            Get.offAllNamed(Routes.LOGIN);
          }
        });

        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
    );
  }
}
