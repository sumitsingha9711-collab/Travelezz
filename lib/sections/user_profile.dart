import 'package:flutter/material.dart';

class UserProfileCard extends StatefulWidget {
  const UserProfileCard({super.key});

  @override
  State<UserProfileCard> createState() => _UserProfileCardState();
}

class _UserProfileCardState extends State<UserProfileCard> {
  // State variables to manage the switch values
  bool _locationSharingEnabled = true;
  bool _emergencyAlertsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileHeader(),
              const SizedBox(height: 24),
              _buildDigitalIdCard(),
              const SizedBox(height: 24),
              _buildSafetyPreferences(),
            ],
          ),
        ),
      ),
    );
  }

  // Section 1: Builds the top user profile header
  Widget _buildProfileHeader() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 35,
          backgroundImage: AssetImage("assets/profile_dummy_image/profile_dummy_image.png"), // Replace with a real image URL
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'John Doe',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              'New York City, USA',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _buildStatusChip('Verified ID'),
                const SizedBox(width: 8),
                _buildStatusChip('Active'),
              ],
            ),
          ],
        ),
      ],
    );
  }

  // Section 2: Builds the bordered Digital ID card
  Widget _buildDigitalIdCard() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.fingerprint, color: Colors.green,size: 30,),
              SizedBox(width: 8),
              Text(
                'Digital ID (Blockchain)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          const Divider(height: 24),
          _buildDetailRow('ID Hash', '0x7f9...a3c2'),
          _buildDetailRow('Last Verified', 'Today, 09:15 AM'),
          _buildDetailRow('Trust Score', '98.5%', valueColor: Colors.green),
        ],
      ),
    );
  }

  // Section 3: Builds the Safety Preferences with switches
  Widget _buildSafetyPreferences() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Safety Preferences',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        _buildSwitchRow(
          'Location Sharing',
          _locationSharingEnabled,
          (value) {
            setState(() {
              _locationSharingEnabled = value;
            });
          },
        ),
        _buildSwitchRow(
          'Emergency Alerts',
          _emergencyAlertsEnabled,
          (value) {
            setState(() {
              _emergencyAlertsEnabled = value;
            });
          },
        ),
      ],
    );
  }

  // Helper method for the small green status chips
  Widget _buildStatusChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.green.shade700,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // Helper method for a label-value row
  Widget _buildDetailRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: valueColor ?? Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // Helper method for a row with a label and a switch
  Widget _buildSwitchRow(
      String label, bool value, ValueChanged<bool> onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 16)),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: Colors.green,
        ),
      ],
    );
  }
}