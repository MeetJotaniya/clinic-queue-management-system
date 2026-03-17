import 'package:get/get.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {


  final isLoading = false.obs;
  final Rx<UserModel?> user = Rx<UserModel?>(null);

  Future<void> login(String email, String password) async {

    isLoading.value = true;

    try {
      final data = await ApiService.post('/auth/login', {
        'email': email,
        'password': password,
      });
      final token = data['token'] as String;
      await ApiService.saveToken(token);
      user.value = UserModel.fromJson(data['user']);
      _navigateByRole(user.value!.role);
    } catch (e) {
      Get.snackbar('Login Failed', e.toString().replaceAll('Exception: ', ''),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }


  void _navigateByRole(String role) {
    switch (role) {
      case 'admin':
        Get.offAllNamed(AppRoutes.adminDashboard);
        break;
      case 'patient':
        Get.offAllNamed(AppRoutes.patientDashboard);
        break;
      case 'receptionist':
        Get.offAllNamed(AppRoutes.receptionistDashboard);
        break;
      case 'doctor':
        Get.offAllNamed(AppRoutes.doctorDashboard);
        break;
      default:
        Get.snackbar('Error', 'Unknown role', snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> logout() async {
    await ApiService.clearToken();
    user.value = null;
    Get.offAllNamed(AppRoutes.login);
  }
}
