import 'package:flutter/material.dart';

class HospitalScreen extends StatefulWidget {
  const HospitalScreen({super.key});

  @override
  State<HospitalScreen> createState() => _HospitalScreenState();
}

class _HospitalScreenState extends State<HospitalScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchText = "";

  final List<Map<String, String>> urbanHospitals = const [
    {
      "name": "Aga Khan University Hospital",
      "type": "Private",
      "address": "Stadium Road, Karachi, Sindh",
      "capacity": "560+ patients",
      "specialty": "Cancer treatment, Surgery, Cardiology"
    },
    {
      "name": "Shaukat Khanum Memorial Cancer Hospital",
      "type": "Private",
      "address": "Johar Town, Lahore, Punjab",
      "capacity": "195+ patients",
      "specialty": "Cancer treatment, Oncology Research"
    },
    {
      "name": "Pakistan Institute of Medical Sciences (PIMS)",
      "type": "Government",
      "address": "G-8/3, Islamabad",
      "capacity": "592+ patients",
      "specialty": "General Surgery, Emergency, Trauma care"
    },
    {
      "name": "Liaquat National Hospital",
      "type": "Private",
      "address": "National Stadium Road, Karachi, Sindh",
      "capacity": "700+ patients",
      "specialty": "Neurosurgery, Transplants, Orthopedics"
    },
    {
      "name": "Jinnah Hospital Lahore",
      "type": "Government",
      "address": "Allama Iqbal Town, Lahore, Punjab",
      "capacity": "1200+ patients",
      "specialty": "General Medicine, Emergency, Pediatrics"
    },
    {
      "name": "Indus Hospital Karachi",
      "type": "Private (Free Services)",
      "address": "Korangi Crossing, Karachi, Sindh",
      "capacity": "300+ patients",
      "specialty": "Surgery, Emergency, Dialysis"
    },
    {
      "name": "Civil Hospital Karachi",
      "type": "Government",
      "address": "M.A. Jinnah Road, Karachi, Sindh",
      "capacity": "1900+ patients",
      "specialty": "General Surgery, Burns, Trauma"
    },
    {
      "name": "Lady Reading Hospital",
      "type": "Government",
      "address": "Peshawar, Khyber Pakhtunkhwa",
      "capacity": "1500+ patients",
      "specialty": "Trauma, Cardiology, Pediatrics"
    },
    {
      "name": "Fauji Foundation Hospital Rawalpindi",
      "type": "Private",
      "address": "Jhelum Road, Rawalpindi, Punjab",
      "capacity": "600+ patients",
      "specialty": "Orthopedics, Surgery, Gynecology"
    },
    {
      "name": "Combined Military Hospital (CMH) Lahore",
      "type": "Government (Military)",
      "address": "Abid Majeed Road, Lahore Cantt, Punjab",
      "capacity": "800+ patients",
      "specialty": "General Surgery, Orthopedics, Emergency"
    },
  ];

  // Rural hospitals list
  final List<Map<String, String>> ruralHospitals = const [
    {
      "name": "District Headquarter Hospital Gilgit",
      "type": "Government",
      "address": "Gilgit, Gilgit-Baltistan",
      "capacity": "200+ patients",
      "specialty": "General Medicine, Maternity, Emergency"
    },
    {
      "name": "Muzaffarabad Combined Military Hospital",
      "type": "Government (Military)",
      "address": "Muzaffarabad, Azad Kashmir",
      "capacity": "250+ patients",
      "specialty": "Trauma, Surgery, General Care"
    },
    {
      "name": "Shaheed Benazir Bhutto District Hospital",
      "type": "Government",
      "address": "Larkana, Sindh (Rural)",
      "capacity": "300+ patients",
      "specialty": "Maternal Health, Emergency, Pediatrics"
    },
    {
      "name": "DHQ Teaching Hospital Dera Ismail Khan",
      "type": "Government",
      "address": "Dera Ismail Khan, Khyber Pakhtunkhwa",
      "capacity": "400+ patients",
      "specialty": "Surgery, Dialysis, Trauma"
    },
    {
      "name": "Sheikh Zayed Hospital Rahim Yar Khan",
      "type": "Government",
      "address": "Rahim Yar Khan, Punjab",
      "capacity": "600+ patients",
      "specialty": "Cardiology, Surgery, Trauma"
    },
  ];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() => _searchText = _searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, String>> _filterList(List<Map<String, String>> list) {
    final query = _searchText.toLowerCase();
    return list.where((h) {
      return h["name"]!.toLowerCase().contains(query) ||
          h["specialty"]!.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredUrban = _filterList(urbanHospitals);
    final filteredRural = _filterList(ruralHospitals);

    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: const Text('Hospitals'),
        backgroundColor: Colors.lightBlueAccent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search bar
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 4)
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: 'Search hospitals...',
                  border: InputBorder.none,
                  icon: Icon(Icons.search, color: Colors.blue),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  // Urban Section
                  const Text(
                    "Top Urban Hospitals",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue),
                  ),
                  const SizedBox(height: 8),
                  ...filteredUrban.map(_buildHospitalCard),

                  const SizedBox(height: 24),
                  // Rural Section
                  const Text(
                    "Top Rural Hospitals",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue),
                  ),
                  const SizedBox(height: 8),
                  ...filteredRural.map(_buildHospitalCard),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHospitalCard(Map<String, String> h) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.blue.shade100),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            h["name"]!,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue),
          ),
          const SizedBox(height: 6),
          Text("Type: ${h["type"]}"),
          Text("Address: ${h["address"]}"),
          Text("Capacity: ${h["capacity"]}"),
          Text("Specialty: ${h["specialty"]}"),
        ],
      ),
    );
  }
}
