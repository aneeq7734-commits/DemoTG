import 'package:flutter/material.dart';
import '../screens/home_screen.dart';

class AuthService {
  // Demo Login: Koi bhi number dalo, ye agli screen par le jayega
  static void loginUser(BuildContext context, String phone) {
    if (phone.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen(phone: phone)),
      );
    }
  }
}