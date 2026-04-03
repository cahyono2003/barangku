import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SignupController extends GetxController {
  final namaLengkapController = TextEditingController();
  final namaTokoController = TextEditingController();
  final alamatTokoController = TextEditingController();
  final noHpController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  // Create observable for password obscure state
  final obscurePassword = true.obs;

  // Example method to toggle password visibility
  void toggleObscurePassword() {
    obscurePassword.value = !obscurePassword.value;
  }

  final obscureConfirmPassword = true.obs;

  void toggleObscureConfirmPassword() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
