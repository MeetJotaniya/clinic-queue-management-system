
class UserModel {
  final int id;
  final String name;
  final String email;
  final String role;
  final int clinicId;
  final String clinicName;
  final String clinicCode;


  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.clinicId,
    required this.clinicName,
    required this.clinicCode,
  });



  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'],
        name: json['name'],
        email: json['email'],
        role: json['role'],
        clinicId: json['clinicId'],
        clinicName: json['clinicName'],
        clinicCode: json['clinicCode'],
      );
}

