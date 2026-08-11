import 'package:flutter/material.dart';
import 'package:p14_klinik/data/dummy_slot.dart';
import 'package:p14_klinik/theme/app_colors.dart';
import 'package:p14_klinik/utils/tanggal_helper.dart';

class DaftarPage extends StatefulWidget {
  const DaftarPage({super.key});

  @override
  State<DaftarPage> createState() => _DaftarPageState();
}

class _DaftarPageState extends State<DaftarPage> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _teleponController = TextEditingController();
  final TextEditingController _keluhanController = TextEditingController();
  String? _selectedJam;

  @override
  void dispose() {
    _namaController.dispose();
    _teleponController.dispose();
    _keluhanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Form Pendaftaran',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
        ),
        backgroundColor: AppColors.white,
        elevation: 0,
        iconTheme: const IconData(0) != null
            ? const IconThemeData(color: AppColors.black)
            : null,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // INFORMASI TANGGAL
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: AppColors.secondary.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    color: AppColors.primary,
                    size: 20.0,
                  ),
                  const SizedBox(width: 10.0),
                  Text(
                    "Jadwal Terapi: ${TanggalHelper.hariIni()}",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20.0),

            //-- SECTION: DATA PASIEN ---
            const Text(
              "NAMA LENGKAP *",
              style: TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6.0),
            TextField(
              controller: _namaController,
              decoration: InputDecoration(
                hintText: 'cth. Adam Malik',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16.0),

            const Text(
              "NOMOR TELEPON/WHATSAPP *",
              style: TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6.0),
            TextField(
              controller: _teleponController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: 'cth. 081234567890',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16.0),

            const Text(
              "KELUHAN / KONDISI *",
              style: TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6.0),
            TextField(
              controller: _keluhanController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Ceritakan singkat keluhan Anda',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 24.0),

            //-- SECTION PILIH SLOT JAM --
            const Text(
              "PILIH SESI JAM LAYANAN *",
              style: TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 4.0),

            const Text(
              "Pilih jam layanan yang tersedia",
              style: TextStyle(fontSize: 12.0, color: AppColors.textSecondary),
            ),

            const SizedBox(height: 12.0),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: dummySlot.length,
              itemBuilder: (context, index) {
                final slot = dummySlot[index];
                final bool isSelected = _selectedJam == slot.jam;

                return GestureDetector(
                  onTap: slot.penuh
                      ? null //jika penuh tombol tidak bisa diklik
                      : () {
                          setState(() {
                            _selectedJam = slot.jam;
                          });
                        },

                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10.0),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 12.0,
                    ),
                    decoration: BoxDecoration(
                      color: slot.penuh
                          ? Colors.grey.shade200
                          : isSelected
                          ? AppColors.primary
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : Colors.transparent,
                        width: 2.0,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.access_time,
                              color: slot.penuh
                                  ? Colors.grey
                                  : isSelected
                                  ? AppColors.white
                                  : AppColors.primary,
                            ),
                            const SizedBox(width: 12.0),
                            Text(
                              slot.jam,
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.bold,
                                color: slot.penuh
                                    ? Colors.grey
                                    : isSelected
                                    ? AppColors.white
                                    : AppColors.black,
                              ),
                            ),
                          ],
                        ),
                        // Badge Sisa Slot
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 6.0,
                          ),
                          decoration: BoxDecoration(
                            color: slot.penuh
                                ? Colors.red.shade100
                                : AppColors.secondary.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Text(
                            slot.penuh ? "Penuh" : "Sisa ${slot.sisa} Bed",
                            style: TextStyle(
                              fontSize: 12.0,
                              fontWeight: FontWeight.bold,
                              color: slot.penuh
                                  ? Colors.red.shade800
                                  : AppColors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 30.0),

            // -- TOMBOL SUBMIT / KONFIRMASI --
            SizedBox(
              width: double.infinity,
              height: 50.0,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.0),
                  ),
                ),
                onPressed: () {
                  // Validasi form sederhana
                  if (_namaController.text.isEmpty ||
                      _teleponController.text.isEmpty ||
                      _selectedJam == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Mohon lengkapi Nama, No Telepon, dan Pilih Jam Layanan!",
                        ),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  // Dialog Sukses
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("Pendaftaran Berhasil!"),
                      content: Text(
                        "Terima kasih ${_namaController.text}.\nAnda terdaftar untuk sesi ${_selectedJam}.",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context); // Tutup dialog
                            setState(() {
                              _namaController.clear();
                              _teleponController.clear();
                              _keluhanController.clear();
                              _selectedJam = null;
                            });
                          },
                          child: const Text("OK"),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text(
                  "Konfirmasi Pendaftaran",
                  style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 30.0),
          ],
        ),
      ),
    );
  }
}
