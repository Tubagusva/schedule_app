import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lite_storage/lite_storage.dart';
import '../models/user_model.dart';
import '../services/storage_service.dart';
import '../auth/auth_controller.dart';

class ProfileController extends GetxController {
  final StorageService _storage = StorageService();

  Rx<User?> currentUser = Rx<User?>(null);
  Rx<ThemeMode> themeMode = ThemeMode.system.obs;
  RxBool isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCurrentUser();
    _loadThemeMode();
  }

  void _loadCurrentUser() async {
    String? userId = await _storage.getCurrentUserId();
    if (userId != null && userId.isNotEmpty) {
      User? user = await _storage.getUserById(userId);
      currentUser.value = user;
    }
  }

  void _loadThemeMode() async {
    try {
      String? savedTheme = LiteStorage.read('theme_mode');
      if (savedTheme != null && savedTheme.isNotEmpty) {
        isDarkMode.value = savedTheme == 'dark';
        themeMode.value = isDarkMode.value ? ThemeMode.dark : ThemeMode.light;
      }
    } catch (e) {
      print('Error loading theme: $e');
    }
  }

  void toggleThemeMode() {
    isDarkMode.toggle();
    ThemeMode newMode = isDarkMode.value ? ThemeMode.dark : ThemeMode.light;
    themeMode.value = newMode;
    Get.changeThemeMode(newMode);
    LiteStorage.write('theme_mode', isDarkMode.value ? 'dark' : 'light');
  }

  void setThemeMode(ThemeMode mode) {
    themeMode.value = mode;
    isDarkMode.value = mode == ThemeMode.dark;
    Get.changeThemeMode(mode);
    LiteStorage.write('theme_mode', mode == ThemeMode.dark ? 'dark' : 'light');
  }

  Future<void> logout() async {
    try {
      final authController = Get.find<AuthController>();
      await authController.logout();
    } catch (e) {
      await _storage.clearCurrentUser();
      Get.offNamed('/auth');
    }
  }

  String getUserGreeting() {
    if (currentUser.value == null) return 'Welcome';
    return 'Hello, ${currentUser.value!.username}';
  }
}
