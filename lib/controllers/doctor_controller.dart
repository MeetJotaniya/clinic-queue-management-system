import 'package:get/get.dart';
import '../models/doctor_queue_model.dart';
import '../models/prescription_model.dart';
import '../services/api_service.dart';


class DoctorController extends GetxController {
  final isLoading = false.obs;
  final queue = <DoctorQueueItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchQueue();
  }


  Future<void> fetchQueue() async {
    isLoading.value = true;
    try {
      final data = await ApiService.get('/doctor/queue');
      queue.value = (data as List).map((e) => DoctorQueueItem.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }


  Future<bool> addPrescription(
      int appointmentId, List<PrescriptionMedicine> medicines, String notes) async {
    isLoading.value = true;
    try {
      await ApiService.post('/prescriptions/$appointmentId', {
        'medicines': medicines.map((m) => m.toJson()).toList(),
        if (notes.isNotEmpty) 'notes': notes,
      });
      return true;
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''),
          snackPosition: SnackPosition.BOTTOM);
      return false;
    } finally {
      isLoading.value = false;
    }
  }


  Future<bool> addReport(
      int appointmentId, String diagnosis, String testRecommended, String remarks) async {
    isLoading.value = true;
    try {
      await ApiService.post('/reports/$appointmentId', {
        'diagnosis': diagnosis,
        if (testRecommended.isNotEmpty) 'testRecommended': testRecommended,
        if (remarks.isNotEmpty) 'remarks': remarks,
      });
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
