import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../models/user_model.dart';
import '../services/storage_service.dart';

class AuthController extends GetxController {
  final StorageService _storage = StorageService();

  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  RxBool isLoginMode = true.obs;
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  @override
  void onClose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void toggleMode() {
    isLoginMode.toggle();
    clearFields();
    errorMessage.value = '';
  }

  void clearFields() {
    usernameController.clear();
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
  }

  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      errorMessage.value = 'Please fill in all fields';
      return;
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';

      User? user = await _storage.getUserByEmail(emailController.text);

      if (user == null) {
        errorMessage.value = 'User not found';
        isLoading.value = false;
        return;
      }

      if (user.password != passwordController.text) {
        errorMessage.value = 'Incorrect password';
        isLoading.value = false;
        return;
      }

      // Success
      await _storage.setCurrentUserId(user.id);
      isLoading.value = false;
      Get.offNamed('/home');
    } catch (e) {
      errorMessage.value = 'Login error: $e';
      isLoading.value = false;
    }
  }

  Future<void> signup() async {
    if (usernameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      errorMessage.value = 'Please fill in all fields';
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      errorMessage.value = 'Passwords do not match';
      return;
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Check if user already exists
      User? existingUser = await _storage.getUserByEmail(emailController.text);
      if (existingUser != null) {
        errorMessage.value = 'User already exists';
        isLoading.value = false;
        return;
      }

      // Create new user
      User newUser = User(
        id: const Uuid().v4(),
        username: usernameController.text,
        email: emailController.text,
        password: passwordController.text,
        createdAt: DateTime.now(),
      );

      await _storage.saveUser(newUser);
      await _storage.setCurrentUserId(newUser.id);

      isLoading.value = false;
      Get.offNamed('/home');
    } catch (e) {
      errorMessage.value = 'Signup error: $e';
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      await _storage.clearCurrentUser();
      clearFields();
      Get.offNamed('/auth');
    } catch (e) {
      errorMessage.value = 'Logout error: $e';
    }
  }
}
