
class QueueEntry {

  final int id;
  final int tokenNumber;
  final String status;
  final String queueDate;
  final int appointmentId;

  QueueEntry({
    required this.id,
    required this.tokenNumber,
    required this.status,
    required this.queueDate,
    required this.appointmentId,
  });


  factory QueueEntry.fromJson(Map<String, dynamic> json) => QueueEntry(
        id: json['id'],
        tokenNumber: json['tokenNumber'],
        status: json['status'],
        queueDate: json['queueDate'] ?? '',
        appointmentId: json['appointmentId'],
      );
}


class AppointmentModel {
  final int id;
  final String appointmentDate;
  final String timeSlot;
  final String status;
  final int patientId;
  final int clinicId;
  final String createdAt;
  final QueueEntry? queueEntry;


  AppointmentModel({
    required this.id,
    required this.appointmentDate,
    required this.timeSlot,
    required this.status,
    required this.patientId,
    required this.clinicId,
    required this.createdAt,
    this.queueEntry,
  });


  factory AppointmentModel.fromJson(Map<String, dynamic> json) => AppointmentModel(
        id: json['id'],
        appointmentDate: json['appointmentDate'] ?? '',
        timeSlot: json['timeSlot'] ?? '',
        status: json['status'] ?? '',
        patientId: json['patientId'] ?? 0,
        clinicId: json['clinicId'] ?? 0,
        createdAt: json['createdAt'] ?? '',
        queueEntry: json['queueEntry'] != null ? QueueEntry.fromJson(json['queueEntry']) : null,
      );
}
