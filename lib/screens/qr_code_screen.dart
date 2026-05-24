import 'package:flutter/material.dart';

class QRCodeScreen extends StatelessWidget {
  const QRCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tourist QR Code")),
      body: Column(
        children: [
          const SizedBox(height: 20),

          // QR Code + Info Card
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 8),
              ],
            ),
            child: Column(
              children: [
                // Replace with actual QR widget
                const Icon(Icons.qr_code, size: 180),
                const SizedBox(height: 20),

                // Tourist Info
                Row(
                  children: const [
                    Icon(Icons.person_outline, color: Colors.blue),
                    SizedBox(width: 10),
                    Text("Tourist Name: Aryan Sharma"),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: const [
                    Icon(Icons.tag, color: Colors.blue),
                    SizedBox(width: 10),
                    Text("Digital ID: TST-1757618638509"),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: const [
                    Icon(Icons.calendar_today, color: Colors.blue),
                    SizedBox(width: 10),
                    Text("Valid Until: February 1, 2026"),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Save & Share buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    // TODO: Implement save function
                  },
                  icon: const Icon(Icons.download),
                  label: const Text("Save"),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    // TODO: Implement share function
                  },
                  icon: const Icon(Icons.share),
                  label: const Text("Share"),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Tip Box
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: const [
                Icon(Icons.lightbulb_outline, color: Colors.orange),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Tip: Screenshot this QR code for quick access when offline",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          // Register Another + Continue to App Buttons
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, "/register");
                    },
                    child: const Text("Register Another"),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, "/geofencing"); // ✅ changed
                    },
                    child: const Text("Continue to App"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
