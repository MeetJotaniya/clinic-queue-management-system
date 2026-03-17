
class QueueModel {

  final int id;
  final int tokenNumber;
  final String status;
  final String queueDate;
  final int appointmentId;
  final String? patientName;
  final String? patientPhone;


  QueueModel({

    required this.id,
    required this.tokenNumber,
    required this.status,
    required this.queueDate,
    required this.appointmentId,
    this.patientName,
    this.patientPhone,
  });


  factory QueueModel.fromJson(Map<String, dynamic> json) {
    final appointment = json['appointment'];
    final patient = appointment?['patient'];
    return QueueModel(
      id: json['id'],
      tokenNumber: json['tokenNumber'],
      status: json['status'],
      queueDate: json['queueDate'] ?? '',
      appointmentId: json['appointmentId'],
      patientName: patient?['name']?.toString(),
      patientPhone: patient?['phone']?.toString(),
    );
  }
}
