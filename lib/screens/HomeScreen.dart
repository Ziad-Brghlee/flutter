import 'package:flutter/material.dart';
import 'MyBookingsScreen.dart';
import 'PastBookingsScreen.dart';
import 'CanceledBookingsScreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        centerTitle: true,
      ),

      // 🔥 Side Menu
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                "Menu",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),

            // Home
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            // My Bookings
            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("My Bookings"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MyBookingsScreen(),
                  ),
                );
              },
            ),

            // Past Bookings
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text("Past Bookings"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PastBookingsScreen(),
                  ),
                );
              },
            ),

            // Canceled Bookings
            ListTile(
              leading: const Icon(Icons.cancel),
              title: const Text("Canceled Bookings"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CanceledBookingsScreen(),
                  ),
                );
              },
            ),

            // Settings
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {},
            ),
          ],
        ),
      ),

      body: const Center(
        child: Text(
          "Welcome Ziad! Choose from the side menu",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}