import 'package:flutter/material.dart';
import 'package:p14_klinik/theme/app_colors.dart';
import 'package:p14_klinik/data/dummy_slot.dart';

class JadwalCard extends StatelessWidget {
  const JadwalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 15.0, right: 15.0, bottom: 15.0),
      padding: EdgeInsets.all(15.0),
      width: double.infinity,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Jadwal Hari ini',
            style: TextStyle(
              fontSize: 18.0,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
          ),

          const SizedBox(height: 15.0),

          ListView.builder(
            shrinkWrap:
                true, //agar tidak rusak tampilan karena listview tidak terbatas
            physics:
                const NeverScrollableScrollPhysics(), //agar tidak bentrok dengan singlescroll

            itemCount: dummySlot
                .length, //menghitung jumlahpanjang sesuai isi data dummySlot
            //membuat listitem berdasarkan index
            //seperti perulangan for
            itemBuilder: (context, index) {
              final slot = dummySlot[index];
              return ListTile(
                title: Text(slot.jam),
                subtitle: Text(
                  "terisi ${slot.terisi} dari ${slot.kapasitas} slot",
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
