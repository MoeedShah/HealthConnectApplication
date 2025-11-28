import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../main.dart'; // Access themeController

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _language = 'UK English';

  void _showInfoDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile(
              title: const Text('UK English 🇬🇧'),
              value: 'UK English',
              groupValue: _language,
              onChanged: (value) {
                setState(() => _language = value.toString());
                Navigator.pop(context);
              },
            ),
            RadioListTile(
              title: const Text('US English 🇺🇸'),
              value: 'US English',
              groupValue: _language,
              onChanged: (value) {
                setState(() => _language = value.toString());
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'General Settings',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.notifications, color: Colors.blue),
                  title: const Text('Notifications'),
                  trailing: const Icon(Icons.info_outline),
                  onTap: () => _showInfoDialog(
                    'Notifications',
                    'Notifications are enabled for health reminders and app alerts.',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.security, color: Colors.blue),
                  title: const Text('Security Settings'),
                  trailing: const Icon(Icons.info_outline),
                  onTap: () => _showInfoDialog(
                    'Security Settings',
                    'Basic app protection is enabled. No account login required.',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Preferences',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            child: Column(
              children: [
                Obx(() => SwitchListTile(
                      value: themeController.isDarkMode.value,
                      onChanged: (val) {
                        themeController.toggleTheme(val);
                      },
                      title: const Text('Dark Mode'),
                      secondary:
                          const Icon(Icons.dark_mode, color: Colors.blue),
                    )),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.language, color: Colors.blue),
                  title: const Text('Language'),
                  trailing: Text(_language),
                  onTap: _showLanguageDialog,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'About',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline, color: Colors.blue),
                  title: const Text('Terms of Service'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showInfoDialog(
                    'Terms of Service',
                    'By using HealthConnect, you agree to our terms and conditions regarding responsible use, data accuracy, and ethical behavior.',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.privacy_tip, color: Colors.blue),
                  title: const Text('Privacy Policy'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showInfoDialog(
                    'Privacy Policy',
                    'HealthConnect respects your privacy. We never sell your data. All personal info is encrypted and used only for health services.',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info, color: Colors.blue),
                  title: const Text('App Version'),
                  trailing: const Text('1.0.0'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
