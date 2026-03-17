import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/patient_controller.dart';

class MyPrescriptionsView extends StatelessWidget {
  const MyPrescriptionsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PatientController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchPrescriptions();
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Prescriptions'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.prescriptions.isEmpty) {
          return const Center(child: Text('No prescriptions found'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.prescriptions.length,
          itemBuilder: (_, i) {
            final p = controller.prescriptions[i];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Appointment #${p.appointmentId}',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    if (p.notes != null && p.notes!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text('Notes: ${p.notes}',
                            style: const TextStyle(color: Colors.grey)),
                      ),
                    const Divider(),
                    ...p.medicines.map((m) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            children: [
                              const Icon(Icons.medication, size: 16, color: Colors.green),
                              const SizedBox(width: 6),
                              Expanded(
                                  child: Text(
                                      '${m.name} - ${m.dosage} for ${m.duration}')),
                            ],
                          ),
                        )),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
