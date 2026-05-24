import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart'; // flutter_lucide for icons
import 'package:google_fonts/google_fonts.dart';

class IndexScreen extends StatelessWidget {
  IndexScreen({super.key});

  final List<Map<String, dynamic>> features = [
    {
      "icon": LucideIcons.shield,
      "title": "Digital Tourist ID",
      "description": "Register and get a secure digital identification",
      "route": "/register",
      "color": Colors.blue,
    },
    {
      "icon": LucideIcons.qrCode,
      "title": "QR Code Access",
      "description": "Quick verification with QR code technology",
      "route": "/qr-code",
      "color": Colors.green,
    },
    {
      "icon": LucideIcons.mapPin,
      "title": "Location Tracking",
      "description": "Real-time safety monitoring and geofencing",
      "route": "/geofencing",
      "color": Colors.blue,
    },
    {
      "icon": LucideIcons.alertTriangle,
      "title": "Emergency SOS",
      "description": "Instant emergency alert system",
      "route": "/panic",
      "color": Colors.red,
    },
    {
      "icon": LucideIcons.users,
      "title": "Authority Dashboard",
      "description": "Administrative panel for authorities",
      "route": "/dashboard",
      "color": Colors.blue,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Hero Section
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(LucideIcons.shield, size: 48, color: Colors.blue),
                ),
                const SizedBox(height: 16),
                Text(
                  "Smart Tourist Safety",
                  style: GoogleFonts.poppins(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  "A comprehensive digital platform ensuring tourist safety through advanced identification, real-time tracking, and emergency response systems.",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, "/register"),
                  icon: const Icon(LucideIcons.arrowRight),
                  label: const Text("Get Started"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 28, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Features Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 220,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: features.length,
              itemBuilder: (context, index) {
                final feature = features[index];
                return GestureDetector(
                  onTap: () => Navigator.pushNamed(context, feature["route"]),
                  child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.grey[200],
                            child: Icon(
                              feature["icon"],
                              size: 28,
                              color: feature["color"],
                            ),
                          ),
                          Text(
                            feature["title"],
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            feature["description"],
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                            textAlign: TextAlign.center,
                          ),
                          OutlinedButton(
                            onPressed: () =>
                                Navigator.pushNamed(context, feature["route"]),
                            child: const Text("Explore"),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 32),

            // Safety Statistics
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatCard("98.5%", "Safety Success Rate", Colors.blue),
                _buildStatCard("24/7", "Emergency Response", Colors.green),
                _buildStatCard("10k+", "Protected Tourists", Colors.blue),
              ],
            ),

            const SizedBox(height: 32),

            // Call to Action
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text(
                      "Ready to stay safe?",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Join thousands of tourists who trust our platform for their safety and security.",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, "/register"),
                          child: const Text("Register Now"),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, "/dashboard"),
                          child: const Text("Authority Portal"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label, Color color) {
    return Expanded(
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                value,
                style: GoogleFonts.poppins(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
