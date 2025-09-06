import 'package:flutter/material.dart';

class MapsScreen extends StatelessWidget{
  const MapsScreen({
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Maps Screen"),
        centerTitle: true,
      ),
      body: Center(
        child: Text("Maps Screen"),
      ),
    );
  }
}