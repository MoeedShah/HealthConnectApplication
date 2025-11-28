import 'package:flutter/material.dart';
import 'donation_service.dart';

class DonationHistoryScreen extends StatefulWidget {
  const DonationHistoryScreen({Key? key}) : super(key: key);

  @override
  _DonationHistoryScreenState createState() => _DonationHistoryScreenState();
}

class _DonationHistoryScreenState extends State<DonationHistoryScreen> {
  List<Map<String, dynamic>> donations = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final data = await DonationService.getDonations();
    setState(() => donations = data.reversed.toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Donation History"),
        backgroundColor: Colors.lightBlue,
      ),
      body: donations.isEmpty
          ? const Center(child: Text("No donations recorded yet."))
          : ListView.builder(
              itemCount: donations.length,
              itemBuilder: (context, index) {
                final d = donations[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    title:
                        Text("Donation ID: ${d['id']} (${d['donationType']})"),
                    subtitle: Text(
                        "Sender: ${d['senderName']} → Receiver: ${d['receiverName']}\nBlood Type: ${d['bloodType']}"),
                  ),
                );
              },
            ),
    );
  }
}
