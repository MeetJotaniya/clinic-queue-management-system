
class DoctorQueueItem {
  final int id;
  final int tokenNumber;
  final String status;
  final String patientName;
  final int patientId;
  final int appointmentId;


  DoctorQueueItem({
    required this.id,
    required this.tokenNumber,
    required this.status,
    required this.patientName,
    required this.patientId,
    required this.appointmentId,
  });


  factory DoctorQueueItem.fromJson(Map<String, dynamic> json) => DoctorQueueItem(
        id: json['id'],
        tokenNumber: json['tokenNumber'],
        status: json['status'] ?? '',
        patientName: json['patientName'] ?? '',
        patientId: json['patientId'],
        appointmentId: json['appointmentId'],
      );
}
