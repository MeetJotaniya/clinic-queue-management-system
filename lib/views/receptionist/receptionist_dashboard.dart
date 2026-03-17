import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/receptionist_controller.dart';
import '../../utils/app_colors.dart';

class ReceptionistDashboard extends StatelessWidget {
  const ReceptionistDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReceptionistController());
    final auth = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Queue Management'),
        actions: [
          IconButton(icon: const Icon(Icons.logout_rounded), onPressed: auth.logout),
        ],
      ),
      body: Column(
        children: [
          Obx(() => Container(
                color: const Color(0xFFEFF6FF),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_month_rounded, color: AppColors.accent),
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
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(q.patientName ?? 'Patient',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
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
          OutlinedButton.icon(
            icon: const Icon(Icons.phone_forwarded_rounded, size: 16),
            label: const Text('Call'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary),
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            onPressed: () => ctrl.updateStatus(id, 'in-progress'),
          ),
          const SizedBox(width: 4),
          OutlinedButton.icon(
            icon: const Icon(Icons.skip_next_rounded, size: 16),
            label: const Text('Skip'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.skipped,
              side: const BorderSide(color: AppColors.skipped),
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            onPressed: () => ctrl.updateStatus(id, 'skipped'),
          ),
        ],
      );
    } else if (status == 'in_progress') {
      return OutlinedButton.icon(
        icon: const Icon(Icons.check_circle_outline_rounded, size: 16),
        label: const Text('Done'),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.done,
          side: const BorderSide(color: AppColors.done),
          padding: const EdgeInsets.symmetric(horizontal: 8),
        ),
        onPressed: () => ctrl.updateStatus(id, 'done'),
      );
    }
    return const SizedBox.shrink();
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'waiting':
        return AppColors.waiting;
      case 'in_progress':
        return AppColors.inProgress;
      case 'done':
        return AppColors.done;
      case 'skipped':
        return AppColors.skipped;
      default:
        return Colors.grey;
    }
  }
}
