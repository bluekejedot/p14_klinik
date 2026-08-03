import 'package:intl/intl.dart';

class TanggalHelper {
  static String hariIni() {
    return DateFormat('EEEE, d MMM yyyy', 'id_ID').format(DateTime.now());
  }
}
