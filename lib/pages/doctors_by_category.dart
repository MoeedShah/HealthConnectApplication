import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Util/doctor_card.dart';
import 'doctor_screen.dart';

class DoctorListByCategoryScreen extends StatelessWidget {
  final String category;

  DoctorListByCategoryScreen({required this.category});

  // Extended dummy doctor data
  final List<Map<String, String>> allDoctors = [
    {
      'name': 'Dr. Zain Ahmad',
      'specialty': 'Dentist',
      'rating': '4.3',
      'image': 'lib/Images/vecteezy_doctor-posing-portrait-photo_27298490.jpg',
    },
    {
      'name': 'Dr. Sana Ali',
      'specialty': 'Surgeon',
      'rating': '4.8',
      'image':
          'lib/Images/vecteezy_ai-generated-a-smiling-doctor-with-glasses-and-a-white-lab_41408858.png',
    },
    {
      'name': 'Pharm.D Amna khan',
      'specialty': 'Pharmacist',
      'rating': '4.7',
      'image': 'lib/Images/Doc3.jpg',
    },
    {
      'name': 'Dr. Muzamil khan',
      'specialty': 'Ortheopedic',
      'rating': '4.0',
      'imagePath': 'lib/Images/Doc4.png',
    },
    {
      'name': 'Dr. Raza Siddiqui',
      'specialty': 'Neurology',
      'rating': '5.0',
      'imagePath': 'lib/Images/Doc4.png',
    },
    {
      'name': 'Dr. Hina Qureshi',
      'specialty': 'Dentist',
      'rating': '4.6',
      'image': 'lib/Images/bermix-studio-ODM_VsTM2QQ-unsplash.jpg',
    },
    {
      'name': 'Dr. Farhan Raza',
      'specialty': 'Dentist',
      'rating': '4.5',
      'image':
          'lib/Images/vecteezy_ai-generated-a-smiling-doctor-with-glasses-and-a-white-lab_41408858.png',
    },
    {
      'name': 'Dr. Fatima Shah',
      'specialty': 'Surgeon',
      'rating': '4.9',
      'image':
          'lib/Images/vecteezy_ai-generated-a-female-doctor-with-a-stethoscope-isolated-on_41409060.png',
    },
    {
      'name': 'Dr. Mehwish Ansari',
      'specialty': 'Surgeon',
      'rating': '4.8',
      'image': 'lib/Images/doc2_.jpg',
    },
    {
      'name': 'Pharm.D Maheen Asghar',
      'specialty': 'Pharmacist',
      'rating': '4.7',
      'image': 'lib/Images/tmvmnt-media-rm7rZYdl3rY-unsplash.jpg',
    },
    {
      'name': 'Dr. Taimoor Shah',
      'specialty': 'Pharmacist',
      'rating': '4.6',
      'image': 'lib/Images/doctor-with-lolly-pop-white-background.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> filteredDoctors =
        allDoctors.where((doc) => doc['specialty'] == category).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('$category Doctors'),
        backgroundColor: Colors.lightBlue.shade300, // Light blue AppBar
      ),
      body: filteredDoctors.isEmpty
          ? Center(child: Text("No doctors available for $category."))
          : ListView.builder(
              itemCount: filteredDoctors.length,
              itemBuilder: (context, index) {
                final doctor = filteredDoctors[index];
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: DoctorCard(
                    doctorImagePath: doctor['image']!,
                    rating: doctor['rating']!,
                    doctorName: doctor['name']!,
                    doctorProfession: doctor['specialty']!,
                    onTap: () => Get.to(() => DoctorDetailScreen(
                          name: doctor['name']!,
                          specialty: doctor['specialty']!,
                          rating: doctor['rating']!,
                          imagePath: doctor['image']!,
                        )),
                  ),
                );
              },
            ),
    );
  }
}
