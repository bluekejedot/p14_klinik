import 'package:flutter/material.dart';
import 'package:p14_klinik/pages/home/widgets/jadwal_card.dart';
import 'package:p14_klinik/theme/app_colors.dart';
import 'package:p14_klinik/pages/home/widgets/header_card.dart';
import 'package:p14_klinik/pages/home/widgets/statistik_card.dart';
import 'package:p14_klinik/data/dummy_slot.dart';
import 'package:p14_klinik/pages/daftar/daftar_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const HomeContent(),
      const DaftarPage(),
      const Scaffold(
        body: Center(child: Text("Halaman Produk (Segera Hadir)")),
      ),
      const Scaffold(
        body: Center(child: Text("Halaman Riwayat (Segera Hadir)")),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: pages[_currentIndex],

      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'Daftar',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Produk',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history),
            label: 'Riwayat',
          ),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final int totalSlot = dummySlot.fold(
      0,
      (total, item) => total + item.kapasitas,
    );
    final int terdaftar = dummySlot.fold(
      0,
      (total, item) => total + item.terisi,
    );
    final int tersedia = dummySlot.fold(0, (total, item) => total + item.sisa);

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            HeaderCard(),
            SizedBox(height: 5.0),
            StatistikCard(
              totalSlot: totalSlot,
              terdaftar: terdaftar,
              tersedia: tersedia,
            ),
            const JadwalCard(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
