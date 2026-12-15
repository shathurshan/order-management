import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:order_management/core/network/api_client.dart';
import 'package:order_management/core/routes/route.names.dart';
import 'package:order_management/data/model/user_model.dart';
import 'package:order_management/data/repositories/auth_repository.dart';
import 'package:order_management/data/service/auth_service.dart';

class LoginController extends GetxController {
  late final AuthRepository authRepository;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  RxBool rememberPassword = false.obs;
  final isLoading = false.obs;
  final user = Rxn<UserModel>();

  @override
  void onInit() {
    final apiClient = ApiClient();
    final authService = AuthService(apiClient);

    authRepository = AuthRepository(authService);
    super.onInit();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    rememberPassword.close();
    super.onClose();
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    if (email.trim().isEmpty || password.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please enter your email and password.',
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    try {
      isLoading.value = true;

      final response = await authRepository.login(
        email: email.trim(),
        password: password,
      );

      user.value = response.data;

      Get.snackbar(
        'Success',
        response.message,
        snackPosition: SnackPosition.BOTTOM,
      );

      // Navigate to dashboard.
      Get.offAllNamed(AppRouteNames.dashbord);

    } catch (e) {
      Get.snackbar(
        'Login Failed',
        e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
