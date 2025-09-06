import 'package:flutter/material.dart';

class EmergencyContactsCard extends StatelessWidget {
  const EmergencyContactsCard({super.key});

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
              // Title
              const Text(
                'Emergency Contacts',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
        
              // Using a helper method to build each contact row
              _buildContactRow(
                icon: Icons.local_hospital_outlined,
                iconColor: Colors.red,
                title: 'Emergency Services',
                subtitle: '911',
                callerIcon: Icons.call,
              ),
              const SizedBox(height: 16),
              _buildContactRow(
                icon: Icons.security_outlined,
                iconColor: Colors.green,
                title: 'Tourist Helpline',
                subtitle: '+1-800-TOURIST',
                callerIcon: Icons.call,
              ),
              const SizedBox(height: 16),
              _buildContactRow(
                icon: Icons.medical_services_outlined,
                iconColor: Colors.orange,
                title: 'Medical Emergency',
                subtitle: '+1-800-MEDICAL',
                callerIcon: Icons.call,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method to build a contact row, accepting a custom trailing widget
  Widget _buildContactRow({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required IconData callerIcon,
  }) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 36),
        const SizedBox(width: 16),
        // Expanded pushes the trailing widget to the far right
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        // The trailing widget is placed here
        IconButton(
          onPressed: (){}, 
          icon: Icon(callerIcon, color: iconColor,size: 30,),
        )
      ],
    );
  }
}