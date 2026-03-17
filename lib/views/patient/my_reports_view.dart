import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/patient_controller.dart';
import '../../utils/app_colors.dart';

class MyReportsView extends StatelessWidget {
  const MyReportsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PatientController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchReports();
    });

    return Scaffold(
      appBar: AppBar(title: const Text('My Reports')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.reports.isEmpty) {
          return const Center(child: Text('No reports found'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.reports.length,
          itemBuilder: (_, i) {
            final r = controller.reports[i];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.folder_open_rounded,
                            color: AppColors.receptionist, size: 18),
                        const SizedBox(width: 6),
                        Text('Appointment #${r.appointmentId}',
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    _row('Diagnosis', r.diagnosis),
                    if (r.testRecommended != null && r.testRecommended!.isNotEmpty)
                      _row('Tests', r.testRecommended!),
                    if (r.remarks != null && r.remarks!.isNotEmpty)
                      _row('Remarks', r.remarks!),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _row(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
                width: 90,
                child: Text(label, style: const TextStyle(color: Colors.grey))),
            Expanded(child: Text(value)),
          ],
        ),
      );
}
