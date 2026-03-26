import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 20),
        SwitchListTile(
          secondary: const Icon(Icons.notifications, color: Colors.blue),
          title: const Text('Notifications'),
          value: true,
          onChanged: (value) {},
        ),
        SwitchListTile(
          secondary: const Icon(Icons.dark_mode, color: Colors.blue),
          title: const Text('Dark Mode'),
          value: false,
          onChanged: (value) {},
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.language, color: Colors.blue),
          title: const Text('Language'),
          trailing: const Text('English'),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.info, color: Colors.blue),
          title: const Text('About'),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            showAboutDialog(
              context: context,
              applicationName: 'L Mobile App',
              applicationVersion: '1.0.0',
            );
          },
        ),
      ],
    );
  }
}