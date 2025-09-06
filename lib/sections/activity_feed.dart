import 'package:flutter/material.dart';

class ActivityFeedCard extends StatelessWidget {
  const ActivityFeedCard({super.key});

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
                'Activity Feed',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
        
              // Using a helper method to build each activity item
              _buildActivityItem(
                icon: Icons.check,
                iconBackgroundColor: Colors.green.shade50,
                iconColor: Colors.green,
                title: 'Safe check-in completed at Times Square',
                subtitle: '5 minutes ago • GPS verified',
              ),
              const SizedBox(
                height: 8,
              ),
              const Divider(height: 24),
              
              const SizedBox(
                height: 8,
              ),
              _buildActivityItem(
                icon: Icons.location_on_outlined,
                iconBackgroundColor: Colors.orange.shade50,
                iconColor: Colors.orange,
                title: 'Entered Museum District safety zone',
                subtitle: '12 minutes ago • AI Risk: Low',
              ),
              
              const SizedBox(
                height: 8,
              ),
              const Divider(height: 24),
              
              const SizedBox(
                height: 8,
              ),
              _buildActivityItem(
                icon: Icons.shield_outlined,
                iconBackgroundColor: Colors.blue.shade50,
                iconColor: Colors.blue,
                title: 'Digital ID verified by blockchain network',
                subtitle: '1 hour ago • Trust score: 98.5%',
              ),
              
              const SizedBox(
                height: 8,
              ),
              const Divider(height: 24),
              
              const SizedBox(
                height: 8,
              ),
              _buildActivityItem(
                icon: Icons.group_add_outlined,
                iconBackgroundColor: Colors.teal.shade50,
                iconColor: Colors.teal,
                title: 'Successfully registered with SafeTour system',
                subtitle: '', // No subtitle for the last item
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method to build a single activity feed item
  Widget _buildActivityItem({
    required IconData icon,
    required Color iconBackgroundColor,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // The Icon
        CircleAvatar(
          radius: 20,
          backgroundColor: iconBackgroundColor,
          child: Icon(icon, color: iconColor, size: 20),
        ),
        const SizedBox(width: 12),

        // The column with the title and subtitle
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
              if (subtitle.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}