import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/doctor_controller.dart';

class AddReportView extends StatelessWidget {
  const AddReportView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DoctorController>();
    final int appointmentId = Get.arguments as int;
    final diagnosisCtrl = TextEditingController();
    final testCtrl = TextEditingController();
    final remarksCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text('Report - Appt #$appointmentId'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: diagnosisCtrl,
              decoration: const InputDecoration(
                  labelText: 'Diagnosis *', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: testCtrl,
              decoration: const InputDecoration(
                  labelText: 'Test Recommended (optional)',
                  border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: remarksCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                  labelText: 'Remarks (optional)', border: OutlineInputBorder()),
            ),
            const Spacer(),
            Obx(() => SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: controller.isLoading.value
                        ? null
                        : () async {
                            if (diagnosisCtrl.text.trim().isEmpty) {
                              Get.snackbar('Error', 'Diagnosis is required',
                                  snackPosition: SnackPosition.BOTTOM);
                              return;
                            }
                            final ok = await controller.addReport(
                              appointmentId,
                              diagnosisCtrl.text.trim(),
                              testCtrl.text.trim(),
                              remarksCtrl.text.trim(),
                            );
                            if (ok) {
                              Get.back();
                              Get.snackbar('Success', 'Report added',
                                  snackPosition: SnackPosition.BOTTOM);
                            }
                          },
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Save Report'),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
