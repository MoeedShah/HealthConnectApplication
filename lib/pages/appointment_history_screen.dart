// lib/pages/appointment_history_screen.dart

import 'package:flutter/material.dart';

// Simple model for an appointment
class Appointment {
  final String name;

  final String hospital;
  final String doctor;
  final DateTime date;

  Appointment({
    required this.name,
    required this.hospital,
    required this.doctor,
    required this.date,
  });
}

// In‑memory service to hold appointments
class AppointmentService {
  // Start with some sample data—your appointment_screen.dart should add to this list
  static final List<Appointment> _appointments = [];
  static List<Appointment> getAll() => List.unmodifiable(_appointments);
  static void addAppointment(Appointment appt) {
    _appointments.add(appt);
  }
}

// Call this in your appointment_screen.dart when booking:
// AppointmentService._appointments.add(newAppointment);

class AppointmentHistoryScreen extends StatefulWidget {
  const AppointmentHistoryScreen({super.key});

  @override
  State<AppointmentHistoryScreen> createState() =>
      _AppointmentHistoryScreenState();
}

class _AppointmentHistoryScreenState extends State<AppointmentHistoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  late List<Appointment> _allAppointments;
  late List<Appointment> _filteredAppointments;

  @override
  void initState() {
    super.initState();
    _allAppointments = AppointmentService.getAll();
    _filteredAppointments = _allAppointments;
    _searchController.addListener(_filter);
  }

  void _filter() {
    final q = _searchController.text.toLowerCase();
    setState(() {
      _filteredAppointments = _allAppointments.where((a) {
        return a.hospital.toLowerCase().contains(q) ||
            a.doctor.toLowerCase().contains(q);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime d) =>
      "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}  ${d.hour % 12 == 0 ? 12 : d.hour % 12}:${d.minute.toString().padLeft(2, '0')} ${d.hour < 12 ? 'AM' : 'PM'}";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: const Text('Appointment History'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by hospital or doctor',
                prefixIcon: const Icon(Icons.search, color: Colors.blue),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // List of appointments
          Expanded(
            child: _filteredAppointments.isEmpty
                ? const Center(
                    child: Text(
                      'No appointments found.',
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredAppointments.length,
                    itemBuilder: (context, i) {
                      final a = _filteredAppointments[i];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                a.hospital,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blueAccent,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text('Doctor: ${a.doctor}'),
                              Text('Patient: ${a.name}'),
                              Text('Date: ${_formatDate(a.date)}'),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
