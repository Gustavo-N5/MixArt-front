import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  String toBrDate() {
    return DateFormat('dd/MM/yyyy').format(this);
  }

  String toBrDateTime() {
    return DateFormat('dd/MM/yyyy HH:mm').format(this);
  }
}
