import 'package:get/get.dart';
import '../models/appointment_model.dart';
import '../models/prescription_model.dart';
import '../models/report_model.dart';
import '../services/api_service.dart';


class PatientController extends GetxController {
  final isLoading = false.obs;
  final appointments = <AppointmentModel>[].obs;
  final prescriptions = <PrescriptionModel>[].obs;
  final reports = <ReportModel>[].obs;
  final Rx<AppointmentModel?> selectedAppointment = Rx<AppointmentModel?>(null);


  @override
  void onInit() {
    super.onInit();
    fetchAppointments();
  }

  Future<void> fetchAppointments() async {
    isLoading.value = true;
    try {
      final data = await ApiService.get('/appointments/my');
      appointments.value = (data as List).map((e) => AppointmentModel.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> fetchAppointmentDetail(int id) async {
    isLoading.value = true;
    try {
      final data = await ApiService.get('/appointments/$id');
      selectedAppointment.value = AppointmentModel.fromJson(data);
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }


  Future<bool> bookAppointment(String date, String timeSlot) async {
    isLoading.value = true;
    try {
      await ApiService.post('/appointments', {
        'appointmentDate': date,
        'timeSlot': timeSlot,
      });
      await fetchAppointments();
      return true;
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''),
          snackPosition: SnackPosition.BOTTOM);
      return false;
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> fetchPrescriptions() async {
    isLoading.value = true;
    try {
      final data = await ApiService.get('/prescriptions/my');
      prescriptions.value = (data as List).map((e) => PrescriptionModel.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> fetchReports() async {
    isLoading.value = true;
    try {
      final data = await ApiService.get('/reports/my');
      reports.value = (data as List).map((e) => ReportModel.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
