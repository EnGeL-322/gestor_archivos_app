import 'package:intl/intl.dart';

class SacDateUtils {
  const SacDateUtils._();

  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy, HH:mm').format(date);
  }
}
