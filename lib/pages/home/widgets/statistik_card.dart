import 'package:flutter/material.dart';
import 'package:p14_klinik/theme/app_colors.dart';
import 'package:p14_klinik/pages/daftar/daftar_page.dart';
import 'package:p14_klinik/utils/tanggal_helper.dart';

class StatistikCard extends StatelessWidget {
  final int totalSlot;
  final int terdaftar;
  final int tersedia;

  const StatistikCard({
    super.key,
    required this.totalSlot,
    required this.terdaftar,
    required this.tersedia,
  });

  @override
  Widget build(BuildContext context) {
    final double progress = terdaftar / totalSlot;

    return Container(
      margin: EdgeInsets.only(left: 15.0, right: 15.0, bottom: 15.0),
      padding: EdgeInsets.all(15.0),
      width: double.infinity,
      height: 270,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15.0),
        border: Border.all(color: AppColors.background),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 20.0,
            offset: Offset(0, 6),
          ),
        ],
      ), // Tutup BoxDecoration

      child: Column(
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pendaftaran hari ini',
                    style: TextStyle(
                      fontSize: 16.0,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    TanggalHelper.hariIni(),
                    style: TextStyle(
                      fontSize: 18.0,
                      color: AppColors.black,
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const Icon(Icons.calendar_month, size: 20.0),
            ],
          ), //Tutup Baris pertama, baris tulisan pendaftaran dan icon
          const SizedBox(height: 20.0),

          // Baris Kedua - Circular dan Teks
          Row(
            children: [
              Center(
                child: SizedBox(
                  width: 90.0,
                  height: 90.0,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned.fill(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                          backgroundColor: AppColors.secondary,
                          value: progress,
                          strokeWidth: 10.0,
                          strokeCap: StrokeCap.round,
                        ),
                      ),

                      // teks didalam circular
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$tersedia',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text('Slot'),
                        ],
                      ), //Tutup Kolom teks circular
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 20.0),

              // Bagian Icon dan Teks jumlah slot
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    infoRow(
                      Icons.people_outline,
                      'Terdaftar',
                      '$terdaftar Pasien',
                    ),
                    const SizedBox(height: 10.0),
                    infoRow(
                      Icons.check_circle_outline,
                      'Total Slot',
                      '$totalSlot Slot',
                    ),
                    const SizedBox(height: 10.0),
                    infoRow(
                      Icons.info_outline,
                      'Tersedia',
                      '$tersedia Slot',
                      valueColor: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
          // SizedBox(height: 30.0),
          Spacer(),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.textPrimary,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),

            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DaftarPage()),
              );
            },
            child: Text(
              'Daftar Sekarang',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16.0),
            ),
          ),
        ], //Tutup Children Kolom Utama
      ), //Tutup Kolom Utama
    ); //Tutup Container utama
  }

  Widget infoRow(
    IconData icon,
    String title,
    String value, {
    Color valueColor = AppColors.black,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.teksrow),
        const SizedBox(width: 8),
        Expanded(
          child: Text(title, style: const TextStyle(color: AppColors.teksrow)),
        ),
        Text(
          value,
          style: TextStyle(fontWeight: FontWeight.bold, color: valueColor),
        ),
      ],
    );
  }
}
