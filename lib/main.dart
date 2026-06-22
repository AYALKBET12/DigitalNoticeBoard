import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(DigitalNoticeBoardApp());
}

class DigitalNoticeBoardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Digital Notice Board',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomeScreen(),
    );
  }
}