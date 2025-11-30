import 'package:flutter/material.dart';
import 'home_page.dart';
import 'profile_page.dart';
import 'settings_page.dart';

class LayoutPage extends StatelessWidget {
  const LayoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    // SEMUA WIDGET KAMU DI SINI
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter layout demo")),
      body: ListView(
        children: [
          Image.asset(
            'assets/images/download.jpg',
            width: 600,
            height: 240,
            fit: BoxFit.cover,
          ),

          // Title
          Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Telkom University",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Bandung, Buah Batu, Indonesia",
                  style: TextStyle(color: Colors.grey),
                )
              ],
            ),
          ),

          // Tombol CALL / ROUTE / SHARE (opsional)
          
          const SizedBox(height: 20),

          // TOMBOL NAVIGASI YANG BENAR
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HomePage()),
                );
              },
              child: const Text("Pergi ke Home Page"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfilePage()),
                );
              },
              child: const Text("Pergi ke Profile Page"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsPage()),
                );
              },
              child: const Text("Pergi ke Settings Page"),
            ),
          ),
        ],
      ),
    );
  }
}
