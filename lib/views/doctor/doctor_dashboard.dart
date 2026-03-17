import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/doctor_controller.dart';
import '../../routes/app_routes.dart';

class DoctorDashboard extends StatelessWidget {
  const DoctorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DoctorController());
    final auth = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Today's Queue"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
              icon: const Icon(Icons.refresh), onPressed: controller.fetchQueue),
          IconButton(icon: const Icon(Icons.logout), onPressed: auth.logout),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.queue.isEmpty) {
          return const Center(child: Text("No patients in today's queue"));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.queue.length,
          itemBuilder: (_, i) {
            final q = controller.queue[i];
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: _statusColor(q.status),
                      child: Text('${q.tokenNumber}',
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(q.patientName,
                              style: const TextStyle(fontWeight: FontWeight.w600)),
                          Text('Status: ${q.status}',
                              style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        TextButton(
                          onPressed: () => Get.toNamed(AppRoutes.addPrescription,
                              arguments: q.appointmentId),
                          child: const Text('Rx', style: TextStyle(fontSize: 12)),
                        ),
                        TextButton(
                          onPressed: () => Get.toNamed(AppRoutes.addReport,
                              arguments: q.appointmentId),
                          style: TextButton.styleFrom(foregroundColor: Colors.orange),
                          child: const Text('Report', style: TextStyle(fontSize: 12)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'waiting':
        return Colors.blue;
      case 'in_progress':
        return Colors.orange;
      case 'done':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
