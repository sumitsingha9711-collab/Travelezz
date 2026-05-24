import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Log attempted route (similar to useEffect + console.error in React)
    final routeName = ModalRoute.of(context)?.settings.name ?? "Unknown";
    debugPrint(
        "404 Error: User attempted to access non-existent route: $routeName");

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "404",
              style: GoogleFonts.poppins(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "Oops! Page not found",
              style: GoogleFonts.poppins(
                fontSize: 20,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/", // Go back to home
                  (route) => false,
                );
              },
              child: Text(
                "Return to Home",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: Colors.blue,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
