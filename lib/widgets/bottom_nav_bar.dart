import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:travellzz/screens/home_scree.dart';
import 'package:travellzz/screens/incidents_screen.dart';
import 'package:travellzz/screens/maps_screen.dart';
import 'package:travellzz/screens/profile_screen.dart';





class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigation();
}


class _BottomNavigation extends State<BottomNavigation>{
  int _selectedIndex = 0;
  List <Widget> screens = const [
    HomeScreen(),
    MapsScreen(),
    IncidentsScreen(),
    ProfileScreen(),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: screens[_selectedIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 26),
        child: GNav(
          duration: Duration(milliseconds: 400),
          selectedIndex: _selectedIndex,
          tabBackgroundColor: Colors.grey[100]!,
          activeColor: Colors.green,
          gap: 8,
          padding: const EdgeInsets.all(16),
          onTabChange: (index) => {
            setState(() {
              _selectedIndex = index;
            }),
          },
          tabs: [
            GButton(icon: Icons.home_outlined, text: 'Home'),
            GButton(icon: Icons.map, text: 'Maps'),
            GButton(icon: Icons.flag, text: 'Incidents'),
            GButton(icon: Icons.person_2_outlined, text: 'Profile')
          ],
        ),
      ),
    );
  }
}