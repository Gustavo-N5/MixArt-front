import 'package:mixart_front/features/bookings/domain/entities/booking_status.dart';

class Booking {
  final String? id;
  final DateTime date;
  final double totalValue;
  final BookingStatus status;

  double get depositValue => totalValue * 0.3;

  Booking({
    this.id,
    required this.date,
    required this.totalValue,
    this.status = BookingStatus.pendente,
  });

  factory Booking.fromMap(Map<String, dynamic> map) {
    final dateRaw = map['eventDate'] ?? map['date'];

    DateTime parsedDate = dateRaw != null
        ? DateTime.parse(dateRaw)
        : DateTime.now();

    return Booking(
      id: map['id']?.toString(),

      date: parsedDate.toLocal(),
      totalValue: (map['totalValue'] as num?)?.toDouble() ?? 0.0,
      status: _parseStatus(map['status'] as int?),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,

      'eventDate': date.toUtc().toIso8601String(),
      'totalValue': totalValue,
      'status': status == BookingStatus.confirmado ? 1 : 0,
    };
  }

  static BookingStatus _parseStatus(int? status) {
    if (status == 1) return BookingStatus.confirmado;
    return BookingStatus.pendente;
  }
}
