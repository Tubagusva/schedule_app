import 'package:get/get.dart';
import '../services/storage_service.dart';

class SplashController extends GetxController {
  final StorageService _storage = StorageService();

  @override
  void onInit() {
    super.onInit();
    _checkAuthStatus();
  }

  void _checkAuthStatus() async {
    await Future.delayed(const Duration(seconds: 2));

    String? userId = await _storage.getCurrentUserId();

    if (userId != null && userId.isNotEmpty) {
      // User is logged in
      Get.offNamed('/home');
    } else {
      // User is not logged in
      Get.offNamed('/auth');
    }
  }
}
