import 'package:flutter/material.dart';

class RecentIncidentsCard extends StatelessWidget {
  const RecentIncidentsCard({super.key});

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
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Recent Incidents',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'View All',
                      style: TextStyle(
                        color: Colors.teal,
                        fontWeight: FontWeight.bold,
                        fontSize: 16
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
        
              // List of incidents
              _buildIncidentRow(
                icon: Icons.warning_amber_rounded,
                iconColor: Colors.orange,
                title: 'Minor Injury',
                location: 'Central Park, Zone A',
                time: '15 mins ago',
                status: 'Active',
                statusColor: Colors.orange,
              ),
              const SizedBox(height: 12),
              _buildIncidentRow(
                icon: Icons.check_circle_outline,
                iconColor: Colors.green,
                title: 'Lost Tourist Found',
                location: 'Museum District',
                time: '1 hour ago',
                status: 'Resolved',
                statusColor: Colors.green,
              ),
              const SizedBox(height: 12),
              _buildIncidentRow(
                icon: Icons.info_outline,
                iconColor: Colors.blue,
                title: 'Weather Advisory',
                location: 'Downtown Area',
                time: '3 hours ago',
                status: 'Info',
                statusColor: Colors.blue,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method to build each incident row to avoid repetition
  Widget _buildIncidentRow({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String location,
    required String time,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor),
          const SizedBox(width: 12),
          // Expanded takes up the available space, pushing the status to the end
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                Text(
                  location,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                ),
                Text(
                  time,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                ),
              ],
            ),
          ),
          Text(
            status,
            style: TextStyle(
              color: statusColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}