import 'package:flutter/material.dart';
import 'profil.dart';
import 'home.dart';  
import 'KeteranganObat.dart';

class HistorisPage extends StatelessWidget {
  const HistorisPage({super.key});
  

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          "Historis Obat",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _itemObat(
              nama: "Ibuprofen",
              dosis: "100 mg",
               context: context,
            ),
            const SizedBox(height: 12),
            _itemObat(
              nama: "Prednisone",
              dosis: "50 mg",
               context: context,
            ),
          ],
        ),
      ),
      // Bottom Navigation
bottomNavigationBar: BottomNavigationBar(
  currentIndex: 0,
  onTap: (index) {
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    }
    else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProfilePage()),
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

  Widget _itemObat({required String nama, required String dosis,required BuildContext context, }) {
    
  return InkWell(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const KeteranganObatPage()),
      );
    },
    borderRadius: BorderRadius.circular(12), // biar efek ripple mengikuti border
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFACADAC)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 51,
                height: 51,
                decoration: const BoxDecoration(
                  color: Color(0xFFD9D9D9),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    dosis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFACADAC),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    ),
  );
}


  
}
