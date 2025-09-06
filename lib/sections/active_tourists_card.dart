import 'package:flutter/material.dart';

class ActiveTouristsCard extends StatelessWidget {
  const ActiveTouristsCard({super.key});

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
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Make the column compact
            crossAxisAlignment: CrossAxisAlignment.start, // Align content to the start
            children: [
              // Top section with icon and main count
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.groups,
                    color: Colors.green.shade600,
                    size: 40,
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Active Tourists',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        '1,247',
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                          fontSize: 28,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
        
              // Divider line
              Divider(
                color: Colors.grey.shade300,
                thickness: 1,
              ),
              const SizedBox(height: 16),
        
              // Bottom section with details
              Column(
                children: [
                  _buildDetailRow('In Safe Zones', '1,198', Colors.green),
                  const SizedBox(height: 8),
                  _buildDetailRow('Needs Attention', '49', Colors.orange),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method to avoid repeating the Row widget for details
  Widget _buildDetailRow(String title, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 16,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}