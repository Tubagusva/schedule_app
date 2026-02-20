import 'package:get/get.dart';
import '../models/user_model.dart';
import '../services/storage_service.dart';

class HomeController extends GetxController {
  final StorageService _storage = StorageService();

  RxInt currentIndex = 0.obs;
  Rx<User?> currentUser = Rx<User?>(null);

  @override
  void onInit() {
    super.onInit();
    _loadCurrentUser();
  }

  void _loadCurrentUser() async {
    String? userId = await _storage.getCurrentUserId();
    if (userId != null && userId.isNotEmpty) {
      User? user = await _storage.getUserById(userId);
      currentUser.value = user;
    }
  }

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
