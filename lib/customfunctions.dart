import 'package:intl/intl.dart';

String formatCurrency(num amount, {int decimalCount = 0}) {
  final formatter = NumberFormat.simpleCurrency(
    decimalDigits: decimalCount,
  );

  return formatter.format(amount);
}