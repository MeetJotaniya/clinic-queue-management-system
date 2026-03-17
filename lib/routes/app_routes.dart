import 'package:get/get.dart';
import '../views/auth/login_view.dart';
import '../views/admin/admin_dashboard.dart';
import '../views/admin/create_user_view.dart';
import '../views/patient/patient_dashboard.dart';
import '../views/patient/book_appointment_view.dart';
import '../views/patient/appointment_detail_view.dart';
import '../views/patient/my_prescriptions_view.dart';
import '../views/patient/my_reports_view.dart';
import '../views/receptionist/receptionist_dashboard.dart';
import '../views/doctor/doctor_dashboard.dart';
import '../views/doctor/add_prescription_view.dart';
import '../views/doctor/add_report_view.dart';

class AppRoutes {
  static const login = '/login';
  static const adminDashboard = '/admin';
  static const createUser = '/admin/create-user';
  static const patientDashboard = '/patient';
  static const bookAppointment = '/patient/book';
  static const appointmentDetail = '/patient/appointment';
  static const myPrescriptions = '/patient/prescriptions';
  static const myReports = '/patient/reports';
  static const receptionistDashboard = '/receptionist';
  static const doctorDashboard = '/doctor';
  static const addPrescription = '/doctor/prescription';
  static const addReport = '/doctor/report';

  static final pages = [
    GetPage(name: login, page: () => const LoginView()),
    GetPage(name: adminDashboard, page: () => const AdminDashboard()),
    GetPage(name: createUser, page: () => const CreateUserView()),
    GetPage(name: patientDashboard, page: () => const PatientDashboard()),
    GetPage(name: bookAppointment, page: () => const BookAppointmentView()),
    GetPage(name: appointmentDetail, page: () => const AppointmentDetailView()),
    GetPage(name: myPrescriptions, page: () => const MyPrescriptionsView()),
    GetPage(name: myReports, page: () => const MyReportsView()),
    GetPage(name: receptionistDashboard, page: () => const ReceptionistDashboard()),
    GetPage(name: doctorDashboard, page: () => const DoctorDashboard()),
    GetPage(name: addPrescription, page: () => const AddPrescriptionView()),
    GetPage(name: addReport, page: () => const AddReportView()),
  ];
}
