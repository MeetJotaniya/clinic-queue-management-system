import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/receptionist_controller.dart';

class ReceptionistDashboard extends StatelessWidget {
  const ReceptionistDashboard({super.key});


  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReceptionistController());
    final auth = Get.find<AuthController>();


    return Scaffold(
      appBar: AppBar(
        title: const Text('Queue Management'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: auth.logout),
        ],
      ),
      body: Column(
        children: [
          Obx(() => Container(
                color: const Color(0xFFEFF6FF),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today, color: Color(0xFF3B82F6)),
                    const SizedBox(width: 8),
                    Text(controller.formattedDate,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    const Spacer(),
                    TextButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: controller.selectedDate.value,
                          firstDate: DateTime.now().subtract(const Duration(days: 30)),
                          lastDate: DateTime.now().add(const Duration(days: 30)),
                        );
                        if (picked != null) controller.changeDate(picked);
                      },
                      child: const Text('Change Date'),
                    ),
                  ],
                ),
              )),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              if (controller.queue.isEmpty) {
                return const Center(child: Text('No queue entries for this date'));
              }
              return RefreshIndicator(
                onRefresh: controller.fetchQueue,
                child: ListView.builder(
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
                                  Text(q.patientName ?? 'Patient',
                                      style: const TextStyle(fontWeight: FontWeight.bold)),
                                  if (q.patientPhone != null)
                                    Text(q.patientPhone!,
                                        style: const TextStyle(
                                            color: Colors.grey, fontSize: 12)),
                                  Chip(
                                    label: Text(q.status,
                                        style: const TextStyle(
                                            fontSize: 11, color: Colors.white)),
                                    backgroundColor: _statusColor(q.status),
                                    padding: EdgeInsets.zero,
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                ],
                              ),
                            ),
                            _actionButtons(q.status, q.id, controller),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }


  Widget _actionButtons(String status, int id, ReceptionistController ctrl) {
    if (status == 'waiting') {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextButton(
            onPressed: () => ctrl.updateStatus(id, 'in-progress'),
            child: const Text('Call'),
          ),
          TextButton(
            onPressed: () => ctrl.updateStatus(id, 'skipped'),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Skip'),
          ),
        ],
      );
    } else if (status == 'in_progress') {
      return TextButton(
        onPressed: () => ctrl.updateStatus(id, 'done'),
        style: TextButton.styleFrom(foregroundColor: Colors.green),
        child: const Text('Done'),
      );
    }
    return const SizedBox.shrink();
  }


  Color _statusColor(String status) {
    switch (status) {
      case 'waiting':
        return Colors.blue;
      case 'in_progress':
        return Colors.orange;
      case 'done':
        return Colors.green;
      case 'skipped':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
