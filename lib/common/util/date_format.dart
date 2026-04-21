import 'package:intl/intl.dart';

String formatDate(String? dateStr) {
  if (dateStr == null) return "No date";

  final date = DateTime.parse(dateStr);
  return DateFormat('dd/MM/yyyy').format(date);
}