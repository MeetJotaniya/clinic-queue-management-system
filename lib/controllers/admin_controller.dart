import 'package:get/get.dart';
import '../services/api_service.dart';

class AdminController extends GetxController {

  final isLoading = false.obs;
  final clinicInfo = {}.obs;
  final users = [].obs;

  @override
  void onInit() {
    super.onInit();
    fetchClinicInfo();
    fetchUsers();
  }


  Future<void> fetchClinicInfo() async {
    try {
      final data = await ApiService.get('/admin/clinic');
      clinicInfo.value = data;
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''),
          snackPosition: SnackPosition.BOTTOM);
    }
  }


  Future<void> fetchUsers() async {
    try {
      final data = await ApiService.get('/admin/users');
      users.value = data is List ? data : [];
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''),
          snackPosition: SnackPosition.BOTTOM);
    }
  }


  Future<bool> createUser({
    required String name,
    required String email,
    required String password,
    required String role,
    String? phone,
  }) async {
    isLoading.value = true;
    try {
      await ApiService.post('/admin/users', {
        'name': name,
        'email': email,
        'password': password,
        'role': role,
        if (phone != null && phone.isNotEmpty) 'phone': phone,
      });
      await fetchUsers();
      return true;
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''),
          snackPosition: SnackPosition.BOTTOM);
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}



