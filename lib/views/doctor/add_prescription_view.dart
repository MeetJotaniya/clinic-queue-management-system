import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/doctor_controller.dart';
import '../../models/prescription_model.dart';
import '../../utils/app_colors.dart';

class AddPrescriptionView extends StatelessWidget {
  const AddPrescriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DoctorController>();
    final int appointmentId = Get.arguments as int;
    final notesCtrl = TextEditingController();
    final medicines = <Map<String, TextEditingController>>[].obs;

    void addMedicine() {
      medicines.add({
        'name': TextEditingController(),
        'dosage': TextEditingController(),
        'duration': TextEditingController(),
      });
    }

    addMedicine();

    return Scaffold(
      appBar: AppBar(
        title: Text('Prescription - Appt #$appointmentId'),
      ),
      body: Obx(() => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ...medicines.asMap().entries.map((entry) {
                final idx = entry.key;
                final m = entry.value;
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Medicine ${idx + 1}',
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                            if (medicines.length > 1)
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline,
                                    color: Colors.red),
                                onPressed: () => medicines.removeAt(idx),
                              ),
                          ],
                        ),
                        TextField(
                          controller: m['name'],
                          decoration: const InputDecoration(
                              labelText: 'Medicine Name', border: OutlineInputBorder()),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: m['dosage'],
                          decoration: const InputDecoration(
                              labelText: 'Dosage',
                              border: OutlineInputBorder()),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: m['duration'],
                          decoration: const InputDecoration(
                              labelText: 'Duration (ex : 5 days)',
                              border: OutlineInputBorder()),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              TextButton.icon(
                icon: const Icon(Icons.add_circle_outline),
                label: const Text('Add Medicine'),
                onPressed: addMedicine,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: notesCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                    labelText: 'Notes (e.g. After food)',
                    border: OutlineInputBorder()),
              ),
              const SizedBox(height: 20),
              Obx(() => SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: controller.isLoading.value
                          ? null
                          : () async {
                              final list = medicines
                                  .map((m) => PrescriptionMedicine(
                                        name: m['name']!.text.trim(),
                                        dosage: m['dosage']!.text.trim(),
                                        duration: m['duration']!.text.trim(),
                                      ))
                                  .where((m) => m.name.isNotEmpty)
                                  .toList();
                              if (list.isEmpty) {
                                Get.snackbar('Error', 'Add at least one medicine',
                                    snackPosition: SnackPosition.BOTTOM);
                                return;
                              }
                              final ok = await controller.addPrescription(
                                  appointmentId, list, notesCtrl.text.trim());
                              if (ok) {
                                Get.back();
                                Get.snackbar('Success', 'Prescription added',
                                    snackPosition: SnackPosition.BOTTOM);
                              }
                            },
                      child: controller.isLoading.value
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('Save Prescription'),
                    ),
                  )),
            ],
          )),
    );
  }
}
