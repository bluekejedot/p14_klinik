import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter/material.dart';
import 'package:p14_klinik/pages/home/home_page.dart';
import 'package:p14_klinik/theme/app_colors.dart';

// void main() {
//   runApp(const MyApp());
// }

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('id_ID', null);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.background,
      ),
      title: 'Klinik Online',
      home: const HomePage(),
    );
  }
}
