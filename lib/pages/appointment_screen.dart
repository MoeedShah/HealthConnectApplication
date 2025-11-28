import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'appointment_history_screen.dart';
import 'package:qr_flutter/qr_flutter.dart';

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key});

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();

  DateTime? _selectedDate;
  String? _selectedHospital;
  String? _selectedDoctor;

  final List<String> _hospitals = [
    'Shifa International',
    'Aga Khan Hospital',
    'Jinnah Hospital',
    'Indus Hospital',
    'Doctors Hospital',
  ];

  final List<String> _doctors = [
    'Dr. Ayesha Khan',
    'Dr. Bilal Ahmed',
    'Dr. Sana Iqbal',
    'Dr. Amir Raza',
    'Dr. Fariha Noor',
  ];

  void _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate() ||
        _selectedDate == null ||
        _selectedHospital == null ||
        _selectedDoctor == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields correctly')),
      );
      return;
    }

    final newAppt = Appointment(
      name: _nameController.text.trim(),
      hospital: _selectedHospital!,
      doctor: _selectedDoctor!,
      date: _selectedDate!,
    );
    AppointmentService.addAppointment(newAppt);

    // QR code data string
    final qrData =
        'Name: ${newAppt.name}\nHospital: ${newAppt.hospital}\nDoctor: ${newAppt.doctor}\nDate: ${DateFormat.yMMMMd().format(newAppt.date)}';

    // Show confirmation dialog with QR
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 80),
              const SizedBox(height: 16),
              const Text('Appointment Confirmed!',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),
              const Text(
                'Your appointment has been successfully booked.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 24),
              // QR Code
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blueAccent, width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(10),
                child: QrImageView(
                  data: qrData,
                  version: QrVersions.auto,
                  size: 180.0,
                  backgroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // close dialog
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const AppointmentHistoryScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  backgroundColor: Colors.blueAccent,
                ),
                child: const Text('View History',
                    style: TextStyle(color: Colors.white)),
              )
            ]),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F7FF),
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        elevation: 2,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          children: [
            // Replace your current header with this:
            // Replace your header widget with this slimmer version:
            Padding(
              padding: const EdgeInsets.only(bottom: 4), // was 12
              child: Column(
                children: [
                  Text(
                    'Book Appointment',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: Colors.blueAccent,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 2), // was 4
                  Container(
                    width: 160,
                    height: 3, // was 4
                    decoration: BoxDecoration(
                      color: Colors.lightBlueAccent,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const SizedBox(height: 24),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  _buildTextField(
                    controller: _nameController,
                    label: 'Full Name',
                    icon: Icons.person,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Required';
                      final pattern = RegExp(r'^[a-zA-Z ]+$');
                      return pattern.hasMatch(v.trim())
                          ? null
                          : 'Only letters allowed';
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildDropdown(
                    label: 'Select Hospital',
                    icon: Icons.local_hospital,
                    value: _selectedHospital,
                    items: _hospitals,
                    onChanged: (val) => setState(() => _selectedHospital = val),
                  ),
                  const SizedBox(height: 16),
                  _buildDropdown(
                    label: 'Select Doctor',
                    icon: Icons.person_pin,
                    value: _selectedDoctor,
                    items: _doctors,
                    onChanged: (val) => setState(() => _selectedDoctor = val),
                  ),
                  const SizedBox(height: 16),
                  _buildDatePicker(),
                  const SizedBox(height: 30),
                  ElevatedButton.icon(
                    onPressed: _submitForm,
                    icon: const Icon(Icons.calendar_today),
                    label: const Text('Secure Your Appointment'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      elevation: 3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blueAccent),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required IconData icon,
    required String? value,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blueAccent),
        ),
        items: items
            .map((item) => DropdownMenuItem(value: item, child: Text(item)))
            .toList(),
        onChanged: onChanged,
        validator: (v) => v == null ? 'Required' : null,
      ),
    );
  }

  Widget _buildDatePicker() {
    return GestureDetector(
      onTap: _pickDate,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
        ),
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        child: Row(
          children: [
            const Icon(Icons.calendar_month, color: Colors.blueAccent),
            const SizedBox(width: 12),
            Text(
              _selectedDate == null
                  ? 'Select Appointment Date'
                  : DateFormat.yMMMMd().format(_selectedDate!),
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
