import 'package:flutter/material.dart';

class StatusInfoBox extends StatelessWidget {
  const StatusInfoBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        
        decoration: BoxDecoration( 
          color: Colors.green.shade50, // Light green background
          borderRadius: BorderRadius.circular(12.0), // Rounded corners
          border: const Border(
            left: BorderSide(
              color: Colors.green, // Green left border
              width: 5.0, // Width of the border
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, // Make the column compact
          crossAxisAlignment: CrossAxisAlignment.start, // Align text to the left
          children: [
            // "Current Status" and "Safe Zone"
            const Text(
              'Current Status',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Safe Zone',
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 20), // Spacer
      
            // "Risk Level" and "Low"
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Risk Level',
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 16,
                  ),
                ),
                const Text(
                  'Low',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // "Last Update" and "2 mins ago"
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Last Update',
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 16,
                  ),
                ),
                Text(
                  '2 mins ago',
                  style: TextStyle(
                    color: Colors.grey.shade800,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}