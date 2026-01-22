import 'package:flut_app/MinumObat.dart';
import 'package:flutter/material.dart';
import 'add_obat.dart';
import 'profil.dart';
import 'HistorisPage.dart';
import 'MinumObat.dart';



class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          "Home",
          style: TextStyle(fontWeight: FontWeight.bold,),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card Biru Atas
           Container(
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: const Color(0xFF5B61F6),
    borderRadius: BorderRadius.circular(16),
  ),
  child: Column(
    children: [
      // Bagian atas: logo kiri, teks kanan
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo besar
          const Icon(
            Icons.medication,
            color: Colors.white,
            size: 70,
          ),
          const SizedBox(width: 16),

          // Kanan: teks + tombol putih
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "O-MBAH",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                // Container putih "Obat? Mbah"
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "Obat? Mbah",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      const SizedBox(height: 16),

      // Container putih bawah (minum & tambah obat)
      Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 255, 255, 255),
          borderRadius: BorderRadius.circular(14),
        ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const MinumObatPage(),
              ),
            );
          },
          child: const _ActionItem(
            icon: Icons.remove_circle_outline,
            label: "Minum\nObat",
            isPurple: true,
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const TambahObatPage(),
              ),
            );
          },
          child: const _ActionItem(
            icon: Icons.add_circle_outline,
            label: "Tambah\nObat",
            isPurple: true,
          ),
        ),
      ],
    ),
      ),
    ],
  ),
),


            const SizedBox(height: 24),
            const Text(
              "Obat yang sedang dikonsumsi",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // List Obat
            const _MedicineTile(name: "Amoxicillin", dose: "100 mg"),
            const _MedicineTile(name: "Lisinopril", dose: "50 mg"),
          ],
        ),
      ),

// Bottom Navigation
bottomNavigationBar: BottomNavigationBar(
  currentIndex: 1,
  onTap: (index) {
    if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProfilePage()),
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

class _ActionItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isPurple;

  const _ActionItem({
    required this.icon,
    required this.label,
    this.isPurple = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isPurple ? const Color(0xFF5B61F6) : Colors.white;

    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}


class _MedicineTile extends StatelessWidget {
  final String name;
  final String dose;

  const _MedicineTile({required this.name, required this.dose});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const CircleAvatar(backgroundColor: Colors.grey),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(dose),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}
