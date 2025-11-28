// screens/doctors_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../Util/doctor_card.dart';
import '../model/user_model.dart';
import '../service/auth_service.dart';
import 'login.dart';
import 'notifications_screen.dart';
import 'appointment_history_screen.dart';
import 'help_support_screen.dart';
import 'settings_screen.dart';

class DoctorsScreen extends StatelessWidget {
  const DoctorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        DoctorCard(
          doctorImagePath: 'lib/Images/Doc4.png',
          rating: '4.9',
          doctorName: 'Dr. Ahmed Farooq',
          doctorProfession: 'Therapist',
          onTap: () => Get.to(() => DoctorDetailScreen(
                name: 'Dr. Ahmed Farooq',
                specialty: 'Therapist',
                rating: '4.9',
                imagePath: 'lib/Images/Doc4.png',
              )),
        ),
        SizedBox(height: 10),
        DoctorCard(
          doctorImagePath: 'lib/Images/doc2_.jpg',
          rating: '4.4',
          doctorName: 'Dr. Louise Bronte',
          doctorProfession: 'Psychologist',
          onTap: () => Get.to(() => DoctorDetailScreen(
                name: 'Dr. Louise Bronte',
                specialty: 'Psychologist',
                rating: '4.4',
                imagePath: 'lib/Images/doc2_.jpg',
              )),
        ),
        SizedBox(height: 10),
        DoctorCard(
          doctorImagePath: 'lib/Images/Doc1.jpg',
          rating: '4.9',
          doctorName: 'Dr. Ahmed Farooq',
          doctorProfession: 'Therapist',
          onTap: () => Get.to(() => DoctorDetailScreen(
                name: 'Dr. Ahmed Farooq',
                specialty: 'Therapist',
                rating: '4.9',
                imagePath: 'lib/Images/Doc1.jpg',
              )),
        ),
        SizedBox(height: 10),
        DoctorCard(
          doctorImagePath: 'lib/Images/doc2_.jpg',
          rating: '4.4',
          doctorName: 'Dr. Louise Bronte',
          doctorProfession: 'Psychologist',
          onTap: () => Get.to(() => DoctorDetailScreen(
                name: 'Dr. Louise Bronte',
                specialty: 'Psychologist',
                rating: '4.4',
                imagePath: 'lib/Images/doc2_.jpg',
              )),
        ),
        SizedBox(height: 10),
        DoctorCard(
          doctorImagePath: 'lib/Images/Doc1.jpg',
          rating: '4.9',
          doctorName: 'Dr. Ahmed Farooq',
          doctorProfession: 'Therapist',
          onTap: () => Get.to(() => DoctorDetailScreen(
                name: 'Dr. Ahmed Farooq',
                specialty: 'Therapist',
                rating: '4.9',
                imagePath: 'lib/Images/Doc1.jpg',
              )),
        ),
        SizedBox(height: 10),
        DoctorCard(
          doctorImagePath: 'lib/Images/doc2_.jpg',
          rating: '4.4',
          doctorName: 'Dr. Louise Bronte',
          doctorProfession: 'Psychologist',
          onTap: () => Get.to(() => DoctorDetailScreen(
                name: 'Dr. Louise Bronte',
                specialty: 'Psychologist',
                rating: '4.4',
                imagePath: 'lib/Images/doc2_.jpg',
              )),
        ),
        DoctorCard(
          doctorImagePath:
              'lib/Images/bruno-rodrigues-279xIHymPYY-unsplash.jpg',
          rating: '4.4',
          doctorName: 'Dr. Muzamil khan',
          doctorProfession: 'ortheopedic',
          onTap: () => Get.to(() => DoctorDetailScreen(
                name: 'Dr. Muzamil khan',
                specialty: 'ortheopedic',
                rating: '4.4',
                imagePath:
                    'lib/Images/bruno-rodrigues-279xIHymPYY-unsplash.jpg',
              )),
        ),
        DoctorCard(
          doctorImagePath: 'lib/Images/Doc1.jpg',
          rating: '5.0',
          doctorName: 'Dr. Raza Siddiqui',
          doctorProfession: 'Neurology',
          onTap: () => Get.to(() => DoctorDetailScreen(
                name: 'Dr. Raza Siddiqui',
                specialty: 'Neurology',
                rating: '5.0',
                imagePath: 'lib/Images/Doc1.jpg',
              )),
        ),
        DoctorCard(
          doctorImagePath: 'lib/Images/tmvmnt-media-rm7rZYdl3rY-unsplash.jpg',
          rating: '4.2',
          doctorName: 'Dr. Mahnoor Fatima',
          doctorProfession: 'Dentist',
          onTap: () => Get.to(() => DoctorDetailScreen(
                name: 'Dr. Mahnoor Fatima',
                specialty: 'Dentist',
                rating: '4.2',
                imagePath: 'lib/Images/tmvmnt-media-rm7rZYdl3rY-unsplash.jpg',
              )),
        ),
        DoctorCard(
          doctorImagePath: 'lib/Images/siednji-leon-lnlSIsiSjjc-unsplash.jpg',
          rating: '4.2',
          doctorName: 'Pharmacist Saba Rehman',
          doctorProfession: 'Dentist',
          onTap: () => Get.to(() => DoctorDetailScreen(
                name: 'Pharmacist Saba Rehman',
                specialty: 'Pharmaicst',
                rating: '4.1',
                imagePath: 'lib/Images/siednji-leon-lnlSIsiSjjc-unsplash.jpg',
              )),
        ),
        DoctorCard(
          doctorImagePath: 'lib/Images/bermix-studio-ODM_VsTM2QQ-unsplash.jpg',
          rating: '4.6',
          doctorName: 'Dr. Hina Qureshi',
          doctorProfession: 'Dentist',
          onTap: () => Get.to(() => DoctorDetailScreen(
                name: 'Dr. Hina Qureshi',
                specialty: 'Dentist',
                rating: '4.6',
                imagePath: 'lib/Images/bermix-studio-ODM_VsTM2QQ-unsplash.jpg',
              )),
        ),
      ],
    );
  }
}

class DoctorDetailScreen extends StatelessWidget {
  final String name, specialty, rating, imagePath;

  const DoctorDetailScreen({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.lightBlue[200],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 70,
              backgroundImage: imagePath.startsWith('https')
                  ? NetworkImage(imagePath)
                  : AssetImage(imagePath),
            ),
            const SizedBox(height: 20),
            Text(name,
                style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87)),
            const SizedBox(height: 8),
            Text(specialty,
                style: const TextStyle(fontSize: 18, color: Colors.black54)),
            const SizedBox(height: 8),
            Text('⭐ $rating / 5.0',
                style: const TextStyle(fontSize: 16, color: Colors.black45)),
            const SizedBox(height: 24),
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('About Doctor',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    Text(
                      'Experienced and compassionate healthcare provider with over 10 years of experience. Specializes in patient-centered care and modern treatment practices.',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: const Icon(Icons.calendar_today),
              label: const Text('Book Appointment'),
              onPressed: () async {
                // 1️⃣ Fetch current user
                final user = await AuthService.getSessionUser();

                // 2️⃣ Create & save the appointment
                final appt = Appointment(
                  name: user!.username,
                  hospital: 'Jinnah Hospital',
                  doctor: name,
                  date: DateTime.now(),
                );
                AppointmentService.addAppointment(appt);

                // 3️⃣ Show the QR dialog
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text('Appointment Confirmed'),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('Scan this QR code:'),
                          const SizedBox(height: 10),
                          SizedBox(
                            width: 150,
                            height: 150,
                            child: QrImageView(
                              data: '$name - $specialty',
                            ),
                          ),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context); // close dialog
                            Get.to(() => const AppointmentHistoryScreen());
                          },
                          child: const Text('View History'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<UserModel?>(
      future: AuthService.getSessionUser(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final user = snapshot.data!;

        return Scaffold(
          backgroundColor: const Color(0xFFE6F2FA),
          body: Column(
            children: [
              const SizedBox(height: 30),
              // Profile Icon
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const CircleAvatar(
                    radius: 45, // Slightly smaller
                    backgroundColor: Colors.white,
                    child:
                        Icon(Icons.person, size: 45, color: Colors.blueAccent),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Username
              Text(
                user.username,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),

              // Profile Options
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    buildProfileTile(
                      icon: Icons.notifications_active_outlined,
                      title: 'Notifications',
                      onTap: () => Get.to(() => const NotificationsScreen()),
                    ),
                    buildProfileTile(
                      icon: Icons.history,
                      title: 'Appointment History',
                      onTap: () =>
                          Get.to(() => const AppointmentHistoryScreen()),
                    ),
                    buildProfileTile(
                      icon: Icons.help_outline,
                      title: 'Help & Support',
                      onTap: () => Get.to(() => const HelpSupportScreen()),
                    ),
                    buildProfileTile(
                      icon: Icons.settings,
                      title: 'Settings',
                      onTap: () => Get.to(() => const SettingsScreen()),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),

              // Logout Button
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      await AuthService.logout();
                      Get.offAll(() => const LoginScreen());
                    },
                    icon: const Icon(Icons.logout, color: Colors.white),
                    label: const Text(
                      'Logout',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      backgroundColor: Colors.blueAccent,
                      shadowColor: Colors.black26,
                      elevation: 4,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  Widget buildProfileTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.blueAccent, size: 24),
        title: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}
