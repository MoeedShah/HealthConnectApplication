import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class DonationService {
  static const String donationKey = "donation_list";

  static Future<void> addDonation(Map<String, dynamic> donation) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> donations = prefs.getStringList(donationKey) ?? [];
    donations.add(jsonEncode(donation));
    await prefs.setStringList(donationKey, donations);
  }

  static Future<List<Map<String, dynamic>>> getDonations() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> donations = prefs.getStringList(donationKey) ?? [];
    return donations.map((d) => jsonDecode(d) as Map<String, dynamic>).toList();
  }
}
