
class PrescriptionMedicine {
  final String name;
  final String dosage;
  final String duration;


  PrescriptionMedicine({required this.name, required this.dosage, required this.duration});


  factory PrescriptionMedicine.fromJson(Map<String, dynamic> json) => PrescriptionMedicine(
        name: json['name'] ?? '',
        dosage: json['dosage'] ?? '',
        duration: json['duration'] ?? '',
      );


  Map<String, dynamic> toJson() => {'name': name, 'dosage': dosage, 'duration': duration};
}


class PrescriptionModel {
  final int id;
  final int appointmentId;
  final List<PrescriptionMedicine> medicines;
  final String? notes;


  PrescriptionModel({
    required this.id,
    required this.appointmentId,
    required this.medicines,
    this.notes,
  });


  factory PrescriptionModel.fromJson(Map<String, dynamic> json) => PrescriptionModel(
        id: json['id'],
        appointmentId: json['appointmentId'],
        medicines: (json['medicines'] as List? ?? [])
            .map((m) => PrescriptionMedicine.fromJson(m))
            .toList(),
        notes: json['notes'],
      );
}
