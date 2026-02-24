import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/auth/login_pages.dart';
// import 'package:flutter_application_1/widgets/splash.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 59, 59, 59)),
      ),
      home: const LoginPages(),
    );
  }
}

