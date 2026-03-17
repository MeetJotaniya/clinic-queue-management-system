import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/admin_controller.dart';
import '../../controllers/auth_controller.dart';
import '../../routes/app_routes.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdminController());
    final auth = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: auth.logout,
          )
        ],
      ),
      body: Obx(() {
        final info = controller.clinicInfo;
        return RefreshIndicator(
          onRefresh: () async {
            await controller.fetchClinicInfo();
            await controller.fetchUsers();
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Clinic Info',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const Divider(),
                      _infoRow('Name', info['name']?.toString() ?? '-'),
                      _infoRow('Code', info['code']?.toString() ?? '-'),
                      _infoRow('Doctors', info['doctorCount']?.toString() ?? '-'),
                      _infoRow('Receptionists', info['receptionistCount']?.toString() ?? '-'),
                      _infoRow('Patients', info['patientCount']?.toString() ?? '-'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                icon: const Icon(Icons.person_add),
                label: const Text('Create New User'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: () => Get.toNamed(AppRoutes.createUser),
              ),
              const SizedBox(height: 16),
              const Text('Users',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ...controller.users.map((u) => Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: _roleColor(u['role']),
                        child: Text(
                          (u['name'] as String? ?? '?')[0].toUpperCase(),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(u['name'] ?? ''),
                      subtitle: Text(u['email'] ?? ''),
                      trailing: Chip(
                        label: Text(u['role'] ?? '',
                            style: const TextStyle(fontSize: 11, color: Colors.white)),
                        backgroundColor: _roleColor(u['role']),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  )),
            ],
          ),
        );
      }),
    );
  }

  Widget _infoRow(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: Colors.grey)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      );


  Color _roleColor(dynamic role) {
    switch (role) {
      case 'doctor':
        return Colors.green;
      case 'receptionist':
        return Colors.orange;
      case 'patient':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }
}
