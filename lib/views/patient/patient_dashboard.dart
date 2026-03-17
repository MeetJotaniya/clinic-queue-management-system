import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/patient_controller.dart';
import '../../routes/app_routes.dart';

class PatientDashboard extends StatelessWidget {
  const PatientDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PatientController());
    final auth = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Hello, ${auth.user.value?.name ?? ''}'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: auth.logout),
        ],
      ),
      body: Obx(() => RefreshIndicator(
            onRefresh: controller.fetchAppointments,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _actionCard(
                        icon: Icons.add_circle_outline,
                        label: 'Book Appointment',
                        color: const Color(0xFF3B82F6),
                        onTap: () => Get.toNamed(AppRoutes.bookAppointment),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _actionCard(
                        icon: Icons.medication_outlined,
                        label: 'My Prescriptions',
                        color: Colors.green,
                        onTap: () => Get.toNamed(AppRoutes.myPrescriptions),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _actionCard(
                        icon: Icons.assignment_outlined,
                        label: 'My Reports',
                        color: Colors.orange,
                        onTap: () => Get.toNamed(AppRoutes.myReports),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text('My Appointments',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                if (controller.isLoading.value)
                  const Center(child: CircularProgressIndicator())
                else if (controller.appointments.isEmpty)
                  const Center(
                      child: Padding(
                    padding: EdgeInsets.all(32),
                    child: Text('No appointments yet', style: TextStyle(color: Colors.grey)),
                  ))
                else
                  ...controller.appointments.map((a) => Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: _statusColor(a.status),
                            child: Text('${a.queueEntry?.tokenNumber ?? '-'}',
                                style: const TextStyle(color: Colors.white, fontSize: 12)),
                          ),
                          title: Text('${a.appointmentDate}  ${a.timeSlot}'),
                          subtitle: Text(
                              'Status: ${a.status}  |  Queue: ${a.queueEntry?.status ?? 'N/A'}'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            Get.toNamed(AppRoutes.appointmentDetail,
                                arguments: a.id);
                          },
                        ),
                      )),
              ],
            ),
          )),
    );
  }

  Widget _actionCard(
      {required IconData icon,
      required String label,
      required Color color,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Column(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 6),
              Text(label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'done':
        return Colors.green;
      case 'in_progress':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }
}
