import 'package:flutter/material.dart';

class DoctorCard extends StatelessWidget {
  final String doctorImagePath;
  final String rating;
  final Function()? onTap;
  final String doctorName;
  final String doctorProfession;

  DoctorCard({
    required this.doctorImagePath,
    required this.rating,
    this.onTap,
    required this.doctorName,
    required this.doctorProfession,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 25.0),
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.blue[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              //picture of doctor
              ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: doctorImagePath.startsWith('https')
                    ? Image.network(
                        doctorImagePath,
                        height: 100,
                      )
                    : Image.asset(
                        doctorImagePath,
                        height: 100,
                      ),
              ),
              SizedBox(
                height: 10,
              ),

              // rating out of 5
              Row(
                children: [
                  Icon(
                    Icons.star,
                    color: Colors.yellow[600],
                  ),
                  Text(rating),
                ],
              ),

              SizedBox(
                height: 10,
              ),
              // doctor Name
              Text(
                doctorName,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),

              SizedBox(
                height: 5,
              ),

              // doctor title
              Text(doctorProfession + ' 7 y.e.')
            ],
          ),
        ),
      ),
    );
  }
}
