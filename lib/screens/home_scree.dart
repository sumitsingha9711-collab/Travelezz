import 'package:flutter/material.dart';
import 'package:travellzz/sections/active_tourists_card.dart';
import 'package:travellzz/sections/activity_feed.dart';
import 'package:travellzz/sections/emergency_contact.dart';
import 'package:travellzz/sections/quick_action_button.dart';
import 'package:travellzz/sections/recent_incident.dart';
import 'package:travellzz/sections/report_incident.dart';
import 'package:travellzz/sections/risk_score_card.dart';
import 'package:travellzz/sections/safety_map_section.dart';
import 'package:travellzz/sections/statue_info_box.dart';
import 'package:travellzz/sections/user_profile.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        actionsPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 12),
        elevation: 5,
        toolbarHeight: 70,
        shadowColor: const Color.fromARGB(255, 224, 221, 221),
        
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.shield_outlined,
                size: 24,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              "Travezz",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            )
          ],
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(
                onPressed: (){},
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  fixedSize: Size(80, 70),
                  alignment: Alignment.center,
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.all(8),
                ),
                child: Icon(Icons.warning,size: 24,)
              ),
              const SizedBox(
                width: 10,
              ),
              IconButton(
                onPressed: (){},
                icon: CircleAvatar(
                  backgroundImage: AssetImage(
                    "assets/profile_dummy_image/profile_dummy_image.png",
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              StatusInfoBox(),
              const SizedBox(
                height: 16,
              ),
              RiskScoreCard(),
              const SizedBox(
                height: 16,
              ),
              ActiveTouristsCard(),
              const SizedBox(
                height: 16,
              ),
              SafetyMapScreen(),
              const SizedBox(
                height: 16,
              ),
              QuickActionsCard(),
              const SizedBox(
                height: 16,
              ),
              RecentIncidentsCard(),
              const SizedBox(
                height: 16,
              ),
              EmergencyContactsCard(),
              const SizedBox(
                height: 16,
              ),
              UserProfileCard(),
              const SizedBox(
                height: 16,
              ),
              ReportIncidentForm(),
              const SizedBox(
                height: 16,
              ),
              ActivityFeedCard(),
            ],
          ),
        ),
      ),
    );
  }
}