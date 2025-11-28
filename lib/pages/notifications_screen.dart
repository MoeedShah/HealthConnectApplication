// lib/pages/notifications_screen.dart

import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _notificationsEnabled = true;
  bool _personalizedEnabled = false;
  bool _soundEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Master Toggle
            _buildToggleCard(
              icon: Icons.notifications,
              title: 'Enable Notifications',
              subtitle: 'Turn all notifications on or off',
              value: _notificationsEnabled,
              onChanged: (bool val) {
                setState(() {
                  _notificationsEnabled = val;
                  if (!val) {
                    _personalizedEnabled = false;
                    _soundEnabled = false;
                  }
                });
              },
            ),
            const SizedBox(height: 16),

            // Personalized Notifications
            _buildToggleCard(
              icon: Icons.person,
              title: 'Personalized Notifications',
              subtitle: 'Receive tips and reminders tailored for you',
              value: _personalizedEnabled,
              onChanged: _notificationsEnabled
                  ? (bool val) => setState(() => _personalizedEnabled = val)
                  : null,
            ),
            const SizedBox(height: 16),

            // Notification Sound
            _buildToggleCard(
              icon: Icons.volume_up,
              title: 'Notification Sound',
              subtitle: 'Play sound when notification arrives',
              value: _soundEnabled,
              onChanged: _notificationsEnabled
                  ? (bool val) => setState(() => _soundEnabled = val)
                  : null,
            ),

            const Spacer(),

            // Save Button
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Notification settings saved')),
                );
              },
              icon: const Icon(Icons.save),
              label: const Text('Save Settings', style: TextStyle(color: Colors.black)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    ValueChanged<bool>? onChanged,    // <-- updated type here
  }) {
    final isEnabled = onChanged != null;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: isEnabled ? Colors.blue.shade100 : Colors.grey.shade300,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 32, color: isEnabled ? Colors.blue : Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isEnabled ? Colors.black : Colors.grey,
                    )),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: isEnabled ? Colors.black54 : Colors.grey,
                    )),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,    // <-- now matches ValueChanged<bool>?
            activeColor: Colors.blue,
          ),
        ],
      ),
    );
  }
}
