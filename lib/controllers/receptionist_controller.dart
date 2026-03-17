import 'package:get/get.dart';
import '../models/queue_model.dart';
import '../services/api_service.dart';


class ReceptionistController extends GetxController {
  final isLoading = false.obs;
  final queue = <QueueModel>[].obs;
  final selectedDate = DateTime.now().obs;


  @override
  void onInit() {
    super.onInit();
    fetchQueue();
  }

  String get formattedDate {
    final d = selectedDate.value;
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }


  Future<void> fetchQueue() async {
    isLoading.value = true;
    try {
      final data = await ApiService.get('/queue?date=$formattedDate');
      queue.value = (data as List).map((e) => QueueModel.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> updateStatus(int queueId, String status) async {
    try {
      await ApiService.patch('/queue/$queueId', {'status': status});
      await fetchQueue();
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''),
          snackPosition: SnackPosition.BOTTOM);
    }
  }


  void changeDate(DateTime date) {
    selectedDate.value = date;
    fetchQueue();
  }
}
