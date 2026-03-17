import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/patient_controller.dart';

class BookAppointmentView extends StatelessWidget {
  const BookAppointmentView({super.key});

  static const List<String> _slots = [
    '09:00-09:15', '09:15-09:30', '09:30-09:45', '09:45-10:00',
    '10:00-10:15', '10:15-10:30', '10:30-10:45', '10:45-11:00',
    '11:00-11:15', '11:15-11:30', '11:30-11:45', '11:45-12:00',
    '14:00-14:15', '14:15-14:30', '14:30-14:45', '14:45-15:00',
    '15:00-15:15', '15:15-15:30', '15:30-15:45', '15:45-16:00',
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PatientController>();
    final selectedDate = DateTime.now().obs;
    final selectedSlot = Rx<String?>(_slots.first);

    String fmt(DateTime d) =>
        '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Appointment'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select Date', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Obx(() => InkWell(
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDate.value,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 60)),
                    );
                    if (picked != null) selectedDate.value = picked;
                  },
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.calendar_today, color: Color(0xFF3B82F6)),
                        const SizedBox(width: 10),
                        Text(fmt(selectedDate.value),
                            style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                  ),
                )),
            const SizedBox(height: 20),
            const Text('Select Time Slot', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Obx(() => DropdownButtonFormField<String>(
                  value: selectedSlot.value,
                  decoration: const InputDecoration(border: OutlineInputBorder()),
                  items: _slots
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (v) => selectedSlot.value = v,
                )),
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
                            final ok = await controller.bookAppointment(
                              fmt(selectedDate.value),
                              selectedSlot.value!,
                            );
                            if (ok) {
                              Get.back();
                              Get.snackbar('Success', 'Appointment booked',
                                  snackPosition: SnackPosition.BOTTOM);
                            }
                          },
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Book Appointment'),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
