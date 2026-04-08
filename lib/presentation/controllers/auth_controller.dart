import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_routes.dart';
import '../../core/validators.dart';
import '../../data/models/user_model.dart';
import '../../domain/usecases/usecases.dart';

class AuthController extends GetxController {
  AuthController({
    required RegisterUseCase registerUseCase,
    required LoginUseCase loginUseCase,
    required LogoutUseCase logoutUseCase,
    required GetCurrentUserUseCase getCurrentUserUseCase,
  })  : _registerUseCase = registerUseCase,
        _loginUseCase = loginUseCase,
        _logoutUseCase = logoutUseCase,
        _getCurrentUserUseCase = getCurrentUserUseCase;

  final RegisterUseCase _registerUseCase;
  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;

  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;
  final currentUser = Rxn<UserModel>();

  @override
  void onInit() {
    super.onInit();
    currentUser.value = _getCurrentUserUseCase();
    if (currentUser.value != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.offAllNamed(AppRoutes.home);
      });
    }
  }

  Future<void> register() async {
    final phone = phoneController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    final phoneError = Validators.validatePhone(phone);
    if (phoneError != null) {
      Get.snackbar('Validation', phoneError);
      return;
    }

    final passwordError = Validators.validatePassword(password);
    if (passwordError != null) {
      Get.snackbar('Validation', passwordError);
      return;
    }

    if (confirmPassword.isEmpty) {
      Get.snackbar('Validation', 'Confirm password is required');
      return;
    }
    if (password != confirmPassword) {
      Get.snackbar('Validation', 'Password and confirm password must match');
      return;
    }

    isLoading.value = true;
    final error = await _registerUseCase(phone, password);
    isLoading.value = false;
    if (error != null) {
      Get.snackbar('Register Failed', error);
      return;
    }
    Get.snackbar('Success', 'Account created successfully');
    Get.offAllNamed(AppRoutes.login);
  }

  Future<void> login() async {
    final phone = phoneController.text.trim();
    final password = passwordController.text.trim();

    final phoneError = Validators.validatePhone(phone);
    if (phoneError != null) {
      Get.snackbar('Validation', phoneError);
      return;
    }

    final passwordError = Validators.validatePassword(password);
    if (passwordError != null) {
      Get.snackbar('Validation', passwordError);
      return;
    }

    isLoading.value = true;
    final user = await _loginUseCase(phone, password);
    isLoading.value = false;
    if (user == null) {
      Get.snackbar('Login Failed', 'Invalid phone or password');
      return;
    }

    currentUser.value = user;
    Get.offAllNamed(AppRoutes.home);
  }

  Future<void> logout() async {
    await _logoutUseCase();
    currentUser.value = null;
    phoneController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    Get.offAllNamed(AppRoutes.login);
  }
}
