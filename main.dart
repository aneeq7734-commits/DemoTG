import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const TitanGridApp());
}

class TitanGridApp extends StatelessWidget {
  const TitanGridApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Titan Grid Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: LoginScreen(),
    );
  }
}