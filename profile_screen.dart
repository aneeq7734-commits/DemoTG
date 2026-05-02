import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 50),
          const Center(
            child: CircleAvatar(radius: 60, backgroundColor: Colors.blue, child: Icon(Icons.person, size: 80, color: Colors.white)),
          ),
          const SizedBox(height: 15),
          const Text("Ismail Bhai", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const Text("+92 300 1234567", style: TextStyle(color: Colors.grey)),
          const Divider(height: 40),
          _profileMenu(Icons.settings, "Settings"),
          _profileMenu(Icons.help_outline, "Help Center"),
          _profileMenu(Icons.logout, "Logout", color: Colors.red),
        ],
      ),
    );
  }

  Widget _profileMenu(IconData icon, String title, {Color color = Colors.black}) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}