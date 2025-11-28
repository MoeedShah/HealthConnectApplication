import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'donation_service.dart';
import '../model/user_model.dart';
import 'donation_history_screen.dart';
import 'dart:convert';

class PeerToPeerDonationScreen extends StatefulWidget {
  const PeerToPeerDonationScreen({Key? key}) : super(key: key);

  @override
  _PeerToPeerDonationScreenState createState() =>
      _PeerToPeerDonationScreenState();
}

class _PeerToPeerDonationScreenState extends State<PeerToPeerDonationScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController senderNameController = TextEditingController();
  final TextEditingController senderPhoneController = TextEditingController();
  final TextEditingController senderAddressController = TextEditingController();

  final TextEditingController receiverNameController = TextEditingController();
  final TextEditingController receiverPhoneController = TextEditingController();
  final TextEditingController receiverAddressController =
      TextEditingController();

  String selectedBloodType = 'A+';
  String selectedDonationType = 'Blood';
  String? donationId;

  final List<String> bloodTypes = [
    'A+',
    'A-',
    'B+',
    'B-',
    'O+',
    'O-',
    'AB+',
    'AB-'
  ];
  final List<String> donationTypes = [
    'Blood',
    'Red Blood Cells',
    'White Blood Cells',
    'Plasma',
    'Organ (Specified)'
  ];

  @override
  void initState() {
    super.initState();
    _prefillSenderInfo();
  }

  Future<void> _prefillSenderInfo() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString("logged_in_user");
    if (userJson != null) {
      // 1️⃣ Decode the JSON string into a Map
      final Map<String, dynamic> userMap = jsonDecode(userJson);

      // 2️⃣ Create your UserModel
      final user = UserModel.fromJson(userMap);

      // 3️⃣ Prefill only the fields you actually have
      setState(() {
        senderNameController.text = user.username;
        senderPhoneController.text = ''; // no phone field
        senderAddressController.text = ''; // no address field
      });
    }
  }

  Future<void> _submitDonation() async {
    if (_formKey.currentState!.validate()) {
      final id = DateTime.now().millisecondsSinceEpoch.toString();
      final donation = {
        "id": id,
        "senderName": senderNameController.text,
        "senderPhone": senderPhoneController.text,
        "senderAddress": senderAddressController.text,
        "receiverName": receiverNameController.text,
        "receiverPhone": receiverPhoneController.text,
        "receiverAddress": receiverAddressController.text,
        "bloodType": selectedBloodType,
        "donationType": selectedDonationType,
        "timestamp": DateTime.now().toString()
      };
      await DonationService.addDonation(donation);

      setState(() => donationId = id);

      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Donation Confirmed"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Donation recorded successfully."),
                const SizedBox(height: 10),
                SizedBox(
                  width: 150,
                  height: 150,
                  child: QrImageView(
                    data:
                        "DonationID:$id | Sender:${senderNameController.text} | Receiver:${receiverNameController.text} | Blood:$selectedBloodType | Type:$selectedDonationType",
                  ),
                ),
                Text("Donation ID: $id",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Close"),
              )
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Peer-to-Peer Donation"),
        backgroundColor: const Color.fromARGB(255, 49, 190, 255),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const DonationHistoryScreen())),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(children: [
            const Text("Sender Details",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextFormField(
              controller: senderNameController,
              decoration: const InputDecoration(labelText: "Sender Name"),
              validator: (v) => v!.isEmpty ? "Enter sender name" : null,
            ),
            TextFormField(
              controller: senderPhoneController,
              decoration: const InputDecoration(labelText: "Sender Phone"),
              keyboardType: TextInputType.phone,
              validator: (v) => v!.isEmpty ? "Enter sender phone" : null,
            ),
            TextFormField(
              controller: senderAddressController,
              decoration: const InputDecoration(labelText: "Sender Address"),
              validator: (v) => v!.isEmpty ? "Enter sender address" : null,
            ),
            const SizedBox(height: 20),
            const Text("Receiver Details",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextFormField(
              controller: receiverNameController,
              decoration: const InputDecoration(labelText: "Receiver Name"),
              validator: (v) => v!.isEmpty ? "Enter receiver name" : null,
            ),
            TextFormField(
              controller: receiverPhoneController,
              decoration: const InputDecoration(labelText: "Receiver Phone"),
              keyboardType: TextInputType.phone,
              validator: (v) => v!.isEmpty ? "Enter receiver phone" : null,
            ),
            TextFormField(
              controller: receiverAddressController,
              decoration: const InputDecoration(labelText: "Receiver Address"),
              validator: (v) => v!.isEmpty ? "Enter receiver address" : null,
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField(
              decoration: const InputDecoration(labelText: "Blood Type"),
              value: selectedBloodType,
              items: bloodTypes
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => selectedBloodType = v!),
            ),
            DropdownButtonFormField(
              decoration: const InputDecoration(labelText: "Donation Type"),
              value: selectedDonationType,
              items: donationTypes
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => selectedDonationType = v!),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              icon: const Icon(Icons.volunteer_activism),
              label: const Text(
                "Submit Donation",
                style: TextStyle(color: Colors.white), // white text
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue, // light blue background
                foregroundColor: Colors.white, // ensures icon is white
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                textStyle:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
              onPressed: _submitDonation,
            ),
          ]),
        ),
      ),
    );
  }
}
