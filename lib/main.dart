import 'package:flutter/material.dart'; // <-- Fixed standard Flutter import
import 'package:contact_app/screens/home_screen.dart';

void main() {
  runApp(const ContactApp());
}

class ContactApp extends StatelessWidget {
  const ContactApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contact App',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}