import 'package:flutter/material.dart';

class IncidentsScreen extends StatelessWidget{
  const IncidentsScreen({
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("IncidentsScreen Screen"),
        centerTitle: true,
      ),
      body: Center(
        child: Text("IncidentsScreen Screen"),
      ),
    );
  }
}