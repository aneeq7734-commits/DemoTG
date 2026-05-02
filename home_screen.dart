import 'package:flutter/material.dart';
// Saari screens ko import karna lazmi hai
import 'spin_screen.dart';
import 'wallet_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final String phone;
  const HomeScreen({super.key, required this.phone});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Bottom Navigation ke liye screens ki list
  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    // Pages ko initialize kar rahe hain
    _pages.add(_buildMainHome()); // Index 0
    _pages.add(const WalletScreen()); // Index 1
    _pages.add(const ProfileScreen()); // Index 2
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blue.shade900,
        title: const Text("TITAN GRID", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      // Yahan hum select ki hui screen dikhayenge
      body: _selectedIndex == 0 ? _buildMainHome() : _pages[_selectedIndex],
      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.blue.shade900,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.wallet), label: "Wallet"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  // Main Home Content (Balance card aur Grid)
  Widget _buildMainHome() {
    return Column(
      children: [
        _buildBalanceCard(),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(15),
            children: [
              _actionTile(
                "Lucky Spin & Win", 
                "Spin the wheel to earn daily coins", 
                Icons.stars, 
                Colors.orange, 
                const SpinScreen()
              ),
              _actionTile(
                "My Wallet", 
                "Withdraw your earnings", 
                Icons.account_balance_wallet, 
                Colors.blue, 
                const WalletScreen()
              ),
              _actionTile(
                "Daily Tasks", 
                "Watch ads & complete missions", 
                Icons.assignment, 
                Colors.green, 
                null // Abhi task screen nahi banai
              ),
              _actionTile(
                "My Profile", 
                "Account settings and info", 
                Icons.person, 
                Colors.purple, 
                const ProfileScreen()
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBalanceCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.blue.shade900,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30), 
          bottomRight: Radius.circular(30)
        ),
      ),
      child: Column(
        children: [
          const Text("TOTAL BALANCE", style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 5),
          const Text("2,540 COINS", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _headerInfo("Level", "Gold"),
              _headerInfo("Rank", "#12"),
            ],
          )
        ],
      ),
    );
  }

  Widget _headerInfo(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 12)),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _actionTile(String title, String sub, IconData icon, Color color, Widget? page) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1), 
          child: Icon(icon, color: color)
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(sub),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          if (page != null) {
            Navigator.push(
              context, 
              MaterialPageRoute(builder: (context) => page)
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("This feature is coming soon!"))
            );
          }
        },
      ),
    );
  }
}