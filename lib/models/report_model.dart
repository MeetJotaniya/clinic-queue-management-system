
class ReportModel {
  final int id;
  final int appointmentId;
  final String diagnosis;
  final String? testRecommended;
  final String? remarks;


  ReportModel({
    required this.id,
    required this.appointmentId,
    required this.diagnosis,
    this.testRecommended,
    this.remarks,
  });


  factory ReportModel.fromJson(Map<String, dynamic> json) => ReportModel(
        id: json['id'],
        appointmentId: json['appointmentId'],
        diagnosis: json['diagnosis'] ?? '',
        testRecommended: json['testRecommended'],
        remarks: json['remarks'],
      );
}
