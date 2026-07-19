import 'package:contact_app/screens/home.dart';
import 'package:contact_app/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:contact_app/screens/splash_screen.dart';

void main() {
  runApp(const ContactApp());
}

class ContactApp extends StatelessWidget {
  const  ContactApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: ' Contacts App',
      debugShowCheckedModeBanner: false,
      home: SplashScreen() ,


    );
  }
}



