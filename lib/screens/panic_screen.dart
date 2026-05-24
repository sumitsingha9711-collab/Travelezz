import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PanicScreen extends StatefulWidget {
  const PanicScreen({super.key});

  @override
  State<PanicScreen> createState() => _PanicPageState();
}

class _PanicPageState extends State<PanicScreen> {
  bool isActivated = false;
  bool loading = false;
  String alertTime = "";

  Future<void> handleSOSPress() async {
    setState(() {
      loading = true;
    });

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;
      final formattedTime = TimeOfDay.now().format(context);

      setState(() {
        isActivated = true;
        loading = false;
        alertTime = formattedTime;
      });

      // Auto-reset after 30 seconds
      Future.delayed(const Duration(seconds: 30), () {
        if (mounted) {
          setState(() {
            isActivated = false;
          });
        }
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text("SOS Alert Sent: Emergency services have been notified."),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        loading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
              "Alert Failed. Please try again or call emergency services."),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 20),

                // Header icon + text
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isActivated
                        ? Colors.green.withOpacity(0.1)
                        : Colors.red.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isActivated ? Icons.check_circle : Icons.warning,
                    size: 48,
                    color: isActivated ? Colors.green : Colors.red,
                  ),
                ),

                const SizedBox(height: 16),
                Text(
                  "Emergency SOS",
                  style: GoogleFonts.poppins(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  isActivated
                      ? "Your emergency alert has been sent"
                      : "Press the button below in case of emergency",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // If SOS not activated
                if (!isActivated) ...[
                  // SOS Button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(180, 180),
                      shape: const CircleBorder(),
                      elevation: 8,
                    ),
                    onPressed: loading ? null : handleSOSPress,
                    child: loading
                        ? Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(
                                height: 30,
                                width: 30,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 3,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text("Sending...",
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  )),
                            ],
                          )
                        : Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.warning, size: 36),
                              const SizedBox(height: 8),
                              Text("SOS",
                                  style: GoogleFonts.poppins(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  )),
                              Text("EMERGENCY",
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                  )),
                            ],
                          ),
                  ),

                  const SizedBox(height: 24),

                  // Instructions
                  _buildCard(
                    title: "How to use SOS",
                    child: Column(
                      children: const [
                        _InstructionStep(
                            number: "1",
                            text: "Press and hold the red SOS button"),
                        _InstructionStep(
                            number: "2",
                            text:
                                "Your location will be shared with emergency services"),
                        _InstructionStep(
                            number: "3",
                            text:
                                "Emergency contacts will be notified automatically"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Emergency Contacts
                  _buildCard(
                    title: "Emergency Contacts",
                    icon: Icons.phone,
                    child: Column(
                      children: const [
                        _ContactRow(name: "Local Emergency", number: "911"),
                        _ContactRow(
                            name: "Tourist Helpline", number: "1-800-TOURIST"),
                        _ContactRow(name: "Embassy", number: "1-800-EMBASSY"),
                      ],
                    ),
                  ),
                ] else ...[
                  // Success State
                  _buildCard(
                    child: Column(
                      children: [
                        const Icon(Icons.check_circle,
                            size: 64, color: Colors.green),
                        const SizedBox(height: 12),
                        Text(
                          "Alert Sent Successfully",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Your location has been shared with authorities and emergency contacts.",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.location_on,
                                size: 18, color: Colors.green),
                            const SizedBox(width: 6),
                            Text("Location shared with authorities",
                                style: GoogleFonts.poppins(fontSize: 14)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.access_time,
                                size: 18, color: Colors.green),
                            const SizedBox(width: 6),
                            Text("Alert sent at $alertTime",
                                style: GoogleFonts.poppins(fontSize: 14)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.phone,
                                size: 18, color: Colors.green),
                            const SizedBox(width: 6),
                            Text("Emergency contacts notified",
                                style: GoogleFonts.poppins(fontSize: 14)),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Next Steps
                  _buildCard(
                    title: "What happens next?",
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("• Emergency services are on their way"),
                        Text("• Stay in a safe location if possible"),
                        Text("• Keep your phone charged and accessible"),
                        Text("• Answer calls from emergency services"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Cancel button
                  OutlinedButton(
                    onPressed: () {
                      setState(() {
                        isActivated = false;
                      });
                    },
                    style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50)),
                    child: const Text("Cancel Alert (for testing)"),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard({Widget? child, String? title, IconData? icon}) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null)
              Row(
                children: [
                  if (icon != null) Icon(icon, color: Colors.blue, size: 20),
                  if (icon != null) const SizedBox(width: 6),
                  Text(title,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      )),
                ],
              ),
            if (title != null) const SizedBox(height: 12),
            if (child != null) child,
          ],
        ),
      ),
    );
  }
}

class _InstructionStep extends StatelessWidget {
  final String number;
  final String text;

  const _InstructionStep({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: const BoxDecoration(
              color: Colors.blue,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final String name;
  final String number;

  const _ContactRow({required this.name, required this.number});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: GoogleFonts.poppins(fontSize: 14)),
          Text(number,
              style: GoogleFonts.robotoMono(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              )),
        ],
      ),
    );
  }
}
