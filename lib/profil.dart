import 'package:flut_app/home.dart';
import 'package:flutter/material.dart';
import 'main.dart';
import 'HistorisPage.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          "Profil",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Foto Profil
            Container(
              width: 180,
              height: 180,
              decoration: const BoxDecoration(
                color: Color(0xFFD9D9D9),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(height: 32),

            // Card Nama
            Container(
  width: double.infinity,
  padding: const EdgeInsets.all(12),
  decoration: BoxDecoration(
    border: Border.all(color: const Color(0xFFACADAC)),
    borderRadius: BorderRadius.circular(12),
  ),
      child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Icon(
        Icons.person,
        size: 28,
        color: Color(0xFF6C63FF), // bisa ganti warna
      ),
      const SizedBox(width: 12),
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nama',
            style: TextStyle(
              fontSize: 18,
              color: Color(0xFF6C63FF),
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Ombah',
            style: TextStyle(
              fontSize: 18,
            ),
          ),
        ],
      ),
    ],
  ),
),
            const SizedBox(height: 16),

            // Card Email
Container(
  width: double.infinity,
  padding: const EdgeInsets.all(12),
  decoration: BoxDecoration(
    border: Border.all(color: const Color(0xFFACADAC)),
    borderRadius: BorderRadius.circular(12),
  ),
      child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Icon(
        Icons.email,
        size: 28,
        color: Color(0xFF6C63FF), // bisa ganti warna
      ),
      const SizedBox(width: 12),
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Alamat Email',
            style: TextStyle(
              fontSize: 18,
              color: Color(0xFF6C63FF),
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'OMbah@example.com',
            style: TextStyle(
              fontSize: 18,
            ),
          ),
        ],
      ),
    ],
  ),
),

            const SizedBox(height: 32),
            // Tombol Keluar
            SizedBox(
              width: double.infinity,
              height: 42,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFDE3B40),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
        (route) => false,
      );
    },
                child: const Text(
                  'Keluar',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      // Bottom Navigation
bottomNavigationBar: BottomNavigationBar(
  currentIndex: 2,
  onTap: (index) {
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    }
    else if (index == 0) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const HistorisPage()),
      );
    }
  },
  items: const [
    BottomNavigationBarItem(icon: Icon(Icons.history), label: "Historis"),
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
  ],
),
    );
  }
}
