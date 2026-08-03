class SlotJadwal {
  final String jam;
  final int kapasitas;
  int terisi;

  SlotJadwal({
    required this.jam,
    required this.kapasitas,
    required this.terisi,
  });

  int get sisa => kapasitas - terisi;
  bool get penuh => sisa == 0;
}
