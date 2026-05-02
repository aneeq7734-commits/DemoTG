import 'package:flutter/material.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Wallet"), backgroundColor: Colors.blue.shade900),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(30),
            color: Colors.blue.shade900,
            child: Column(
              children: [
                const Text("Available Balance", style: TextStyle(color: Colors.white70)),
                const Text("2,540 Coins", style: TextStyle(color: Colors.white, fontSize: 35, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                const Text("≈ PKR 250.00", style: TextStyle(color: Colors.yellowAccent, fontSize: 18)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Align(alignment: Alignment.centerLeft, child: Text("Withdraw Methods", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          ),
          _withdrawOption("Easypaisa", "assets/easypaisa.png", Colors.green),
          _withdrawOption("JazzCash", "assets/jazzcash.png", Colors.red),
        ],
      ),
    );
  }

  Widget _withdrawOption(String title, String img, Color color) {
    return Card(
      margin: const EdgeInsets.all(15),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(Icons.account_balance_wallet, color: color)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {},
      ),
    );
  }
}