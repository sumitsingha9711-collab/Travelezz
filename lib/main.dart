import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// Screens
import 'screens/splash_screen.dart';
import 'screens/register_screen.dart';
import 'screens/panic_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/qr_code_screen.dart';
import 'screens/geofencing_screen.dart';
import 'screens/not_found_screen.dart';

// Widgets
import 'widgets/bottom_nav_bar.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travezz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),

      // Starting screen
      initialRoute: "/splash",

      // Routes
      routes: {
        "/splash": (context) => const SplashScreen(),
        "/register": (context) => const RegisterScreen(),
        "/panic": (context) => const PanicScreen(),
        "/dashboard": (context) => const DashboardScreen(),
        "/qr-code": (context) => const QRCodeScreen(),
        "/geofencing": (context) => const GeofencingScreen(),
        "/home": (context) => const BottomNavBar(),
      },

      // If route not found
      onUnknownRoute: (settings) => MaterialPageRoute(
        builder: (_) => const NotFoundScreen(),
      ),
    );
  }
}
