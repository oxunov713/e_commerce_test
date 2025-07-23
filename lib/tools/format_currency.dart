import 'package:intl/intl.dart';

String formatCurrency(num amount) {
  final formatter = NumberFormat("#,##0", "ru_RU");
  return "${formatter.format(amount)} сум";
}
