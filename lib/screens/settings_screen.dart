import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Settings'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Notification Preferences Section
            _buildSectionHeader('Notification Preferences'),
            _buildSwitchTile('Enable Notifications', true),
            const SizedBox(height: 8),
            _buildSubSection('Choose Notification Types'),
            _buildCheckboxTile('Application Updates', true),
            _buildCheckboxTile('Messages from Companies', true),
            _buildCheckboxTile('Internship Reminders', true),
            _buildCheckboxTile('Feedback Requests', false),
            _buildCheckboxTile('System Announcements', true),
            const Divider(height: 40),

            // Notification Frequency Section
            _buildSectionHeader('Notification Frequency'),
            _buildRadioTile('Real-Time Alerts', true),
            _buildRadioTile('Daily Digest', false),
            _buildRadioTile('Weekly Summary', false),
            const Divider(height: 40),

            // Notification Channels Section
            _buildSectionHeader('Notification Channels'),
            _buildSwitchTile('Push Notifications', true),
            _buildSwitchTile('Email Notifications', true),
            _buildSwitchTile('SMS Notifications', false),
            const Divider(height: 40),

            // Sounds and Vibration Section
            _buildSectionHeader('Sounds and Vibration'),
            _buildDropdownTile('Custom Sound', ['Default', 'Chime', 'Bell']),
            _buildDropdownTile('Ringtone', ['Tone 1', 'Tone 2', 'Tone 3']),
            _buildDropdownTile('Candlestick', ['Option 1', 'Option 2']),
            _buildSwitchTile('Vibrate', true),
            const Divider(height: 40),

            // Do Not Disturb Section
            _buildSectionHeader('Do Not Disturb'),
            _buildTimeTile('Time (Quiet hours)'),
            _buildCheckboxTile('Archived Notifications', true),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSubSection(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildSwitchTile(String title, bool value) {
    return SwitchListTile(
      title: Text(title),
      value: value,
      onChanged: (bool newValue) {},
    );
  }

  Widget _buildCheckboxTile(String title, bool value) {
    return CheckboxListTile(
      title: Text(title),
      value: value,
      onChanged: (bool? newValue) {},
      controlAffinity: ListTileControlAffinity.leading,
    );
  }

  Widget _buildRadioTile(String title, bool selected) {
    return RadioListTile<bool>(
      title: Text(title),
      value: selected,
      groupValue: true,
      onChanged: (bool? value) {},
    );
  }

  Widget _buildDropdownTile(String title, List<String> options) {
    return ListTile(
      title: Text(title),
      trailing: DropdownButton<String>(
        value: options.first,
        items: options.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: (String? newValue) {},
      ),
    );
  }

  Widget _buildTimeTile(String title) {
    return ListTile(
      title: Text(title),
      trailing: const Text('10:00 PM - 7:00 AM'),
      onTap: () {
        // Show time picker
      },
    );
  }
}