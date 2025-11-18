import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/care_tips_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(PlantCareApp());
}

class PlantCareApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Plant Care Guide',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: HomeScreen(),
      routes: {
        '/home': (context) => HomeScreen(),
        '/care_tips': (context) => CareTipsScreen(),
        '/settings': (context) => SettingsScreen(),
      },
    );
  }
}
