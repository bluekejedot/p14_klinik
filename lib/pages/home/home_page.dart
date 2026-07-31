import 'package:flutter/material.dart';
import 'package:p14_klinik/theme/app_colors.dart';
import 'package:p14_klinik/pages/home/widgets/header_card.dart';
import 'package:p14_klinik/pages/home/widgets/statistik_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              HeaderCard(),
              SizedBox(height: 5.0),
              StatistikCard(totalSlot: 16, terdaftar: 12, tersedia: 4),
              Placeholder(),
              SizedBox(height: 20),
              Placeholder(),
              SizedBox(height: 20),
              Placeholder(),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        destinations: [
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
            icon: Icon(Icons.history),
            selectedIcon: Icon(Icons.history),
            label: 'Riwayat',
          ),
        ],
      ),
    );
  }
}
