import 'package:flutter/material.dart';
import 'package:p14_klinik/theme/app_colors.dart';

class HeaderCard extends StatelessWidget {
  const HeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 15.0, left: 15.0, right: 15.0),
      padding: EdgeInsets.all(15.0),
      width: double.infinity,
      height: 200,

      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(15.0),
      ),

      // Kolom Utama
      child: Column(
        children: [
          // Baris Pertama, selamat datang dan icon call
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Selamat Datang di',
                    style: TextStyle(
                      color: AppColors.secondary,
                      fontSize: 16.0,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    'Klinik Fisioterapi',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 24.0,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'Pbun Online',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 24.0,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  SizedBox(height: 30),

                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: AppColors.white,
                        size: 20.0,
                      ),
                      SizedBox(width: 5.0),
                      Text(
                        'Jl. Bhayangkara City',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        color: AppColors.white,
                        size: 20.0,
                      ),
                      SizedBox(width: 5.0),
                      Text(
                        "Jam Buka : 16.00 - 22.00 WIB",
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Spacer(),
              CircleAvatar(
                radius: 24.0,
                backgroundColor: Colors.white.withValues(alpha: 0.18),
                child: Icon(Icons.call, size: 22.0, color: AppColors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
