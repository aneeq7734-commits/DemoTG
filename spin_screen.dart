import 'package:flutter/material.dart';

class SpinScreen extends StatefulWidget {
  const SpinScreen({super.key});
  @override
  State<SpinScreen> createState() => _SpinScreenState();
}

class _SpinScreenState extends State<SpinScreen> {
  bool isSpinning = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lucky Spin")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("SPIN & EARN COINS", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            // Dummy Spin Wheel Representation
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 300, width: 300,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.blue.shade900, width: 10),
                    gradient: const SweepGradient(colors: [Colors.red, Colors.blue, Colors.green, Colors.yellow, Colors.red]),
                  ),
                ),
                const Icon(Icons.navigation, size: 50, color: Colors.white),
              ],
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade900,
                padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                shape: StadiumBorder(),
              ),
              onPressed: isSpinning ? null : () {
                setState(() => isSpinning = true);
                Future.delayed(const Duration(seconds: 3), () {
                  setState(() => isSpinning = false);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Congrats! You won 100 Coins")));
                });
              },
              child: Text(isSpinning ? "SPINNING..." : "SPIN NOW", style: const TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}