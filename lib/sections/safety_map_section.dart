import 'package:flutter/material.dart';

class SafetyMapScreen extends StatelessWidget {
  const SafetyMapScreen({super.key});


  @override
  Widget build(BuildContext context) {

    final bool width = MediaQuery.of(context).size.width < 600;

    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,             
          ),
          width: MediaQuery.of(context).size.width,
          height: 550,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header Row
              Container(
                padding: EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text( width ? 
                      "Safety\nMap" : "Safety Map",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        fixedSize: Size(120, 60),
                        alignment: Alignment.center,
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.all(8),
                      ),
                      onPressed: (){}, 
                      child: Text(width ? "Geo-Fencing\nON" : "Geo-Fencing ON", textAlign: TextAlign.center,),
                    ),
                    const SizedBox(width: 10),
                    /// Refresh button
                    ElevatedButton(
                      onPressed: (){},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade100,
                        padding: EdgeInsets.all(8),
                        fixedSize: Size(100, 60)
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.refresh_rounded),
                          const SizedBox(
                            height: 2,
                          ),
                          Text(
                            'Refresh'
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
          
              /// Map Area
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: Stack(
                    children: [
                      /// Background map placeholder
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.blue.shade200),
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.blue.shade50,
                        ),
                      ),
                            
                      /// Safe Zone
                      Positioned(
                        top: 40,
                        left: 40,
                        child: Container(
                          width: 140,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            border: Border.all(color: Colors.green),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 10,
                              ),
                              Text("Safe Zone",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green
                                  )
                              ),
                              SizedBox(height: 4),
                              Text(
                                "847 tourists",
                                style: TextStyle(
                                  color: Colors.greenAccent[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                            
                      /// Caution Zone
                      Positioned(
                        top: 60,
                        left: 200,
                        child: Container(
                          width: 140,
                          height: 90,
                          decoration: BoxDecoration(
                            color: Colors.orange.shade100,
                            border: Border.all(color: Colors.orange),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(Icons.warning,
                                  color: Colors.orange, size: 18),
                              SizedBox(height: 4),
                              Text("Caution",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.orange)),
                              SizedBox(height: 4),
                              Text(
                                "23 tourists",
                                style: TextStyle(
                                  color: Colors.orangeAccent[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                            
                      /// Restricted Zone
                      Positioned(
                        bottom: 60,
                        left: 80,
                        child: Container(
                          width: 140,
                          height: 90,
                          decoration: BoxDecoration(
                            color: Colors.red.shade100,
                            border: Border.all(color: Colors.red),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(Icons.block,
                                  color: Colors.red, size: 18),
                              SizedBox(width: 4),
                              Text("Restricted",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red)),
                              SizedBox(height: 4),
                              Text(
                                "0 tourists",
                                style: TextStyle(
                                  color: Colors.redAccent[700]
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                            
                      /// Tourist dots (for demo)
                      Positioned(
                          top: 90,
                          left: 90,
                          child: CircleAvatar(radius: 5, backgroundColor: Colors.blue)),
                      Positioned(
                          top: 120,
                          left: 60,
                          child: CircleAvatar(radius: 5, backgroundColor: Colors.blue)),
                      Positioned(
                          bottom: 100,
                          right: 100,
                          child: CircleAvatar(radius: 5, backgroundColor: Colors.blue)),
                            
                      /// Map controls (+, -, settings)
                      Positioned(
                        right: 2,
                        bottom: 2,
                        child: Column(
                          children: [
                            FloatingActionButton(
                              heroTag: "zoom_in",
                              onPressed: () {},
                              mini: true,
                              backgroundColor: Colors.white,
                              child: const Icon(Icons.add, color: Colors.black),
                            ),
                            const SizedBox(height: 8),
                            FloatingActionButton(
                              heroTag: "zoom_out",
                              onPressed: () {},
                              mini: true,
                              backgroundColor: Colors.white,
                              child: const Icon(Icons.remove, color: Colors.black),
                            ),
                            const SizedBox(height: 8),
                            FloatingActionButton(
                              heroTag: "settings",
                              onPressed: () {},
                              mini: true,
                              backgroundColor: Colors.white,
                              child: const Icon(Icons.settings,
                                  color: Colors.black),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
    );
  }
}
