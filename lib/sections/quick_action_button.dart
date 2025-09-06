import 'package:flutter/material.dart';

class QuickActionsCard extends StatelessWidget {
  const QuickActionsCard({super.key});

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
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
        
              // Using a helper method to create each button
              _buildActionButton(
                icon: Icons.warning,
                label: 'Report Emergency',
                color: Colors.red,
                onPressed: () {
                  // Add your emergency report logic here
                },
              ),
              const SizedBox(height: 12),
              _buildActionButton(
                icon: Icons.flag,
                label: 'Report Incident',
                color: Colors.orange,
                onPressed: () {
                  // Add your incident report logic here
                },
              ),
              const SizedBox(height: 12),
              _buildActionButton(
                icon: Icons.check_circle,
                label: 'Safe Check-In',
                color: Colors.green,
                onPressed: () {
                  // Add your safe check-in logic here
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method to build a styled action button to avoid code repetition
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      height: 60,
      width: double.infinity, // Make the button take the full width
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(
          icon, 
          color: Colors.white,
          size: 26,
        ),
        label: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
      ),
    );
  }
}