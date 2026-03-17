import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/patient_controller.dart';
import '../../utils/app_colors.dart';

class AppointmentDetailView extends StatelessWidget {
  const AppointmentDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PatientController>();
    final int id = Get.arguments as int;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchAppointmentDetail(id);
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Appointment Details')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final a = controller.selectedAppointment.value;
        if (a == null) return const Center(child: Text('No data'));
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _section('Appointment', Icons.event_rounded, [
              _row('Date', a.appointmentDate),
              _row('Time Slot', a.timeSlot),
              _row('Status', a.status),
            ]),
            if (a.queueEntry != null)
              _section('Queue', Icons.queue_rounded, [
                _row('Token #', '${a.queueEntry!.tokenNumber}'),
                _row('Queue Status', a.queueEntry!.status),
              ]),
          ],
        );
      }),
    );
  }

  Widget _section(String title, IconData icon, List<Widget> children) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: AppColors.primary, size: 18),
                  const SizedBox(width: 6),
                  Text(title,
                      style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary)),
                ],
              ),
              const Divider(),
              ...children,
            ],
          ),
        ),
      );

  Widget _row(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: Colors.grey)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      );
}
