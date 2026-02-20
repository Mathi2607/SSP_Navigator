import 'package:flutter/material.dart';
import 'pages/welcome_page.dart';
import 'models/user.dart';

void main() {
  runApp(const SSPApp());
}

class SSPApp extends StatelessWidget {
  const SSPApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SSP Emergency Navigator',
      home: WelcomeScreen(
        user: User(name: "guest"),
      ),
    );
  }
}
