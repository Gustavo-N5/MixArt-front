import 'package:mixart_front/features/bookings/domain/entities/booking_status.dart';
import '../../domain/repositories/booking_repository.dart';
import '../../domain/entities/booking.dart';
import 'package:dio/dio.dart';

class BookingRepositoryImpl implements BookingRepository {
  final Dio dio;
  BookingRepositoryImpl(this.dio);

  @override
  Future<void> createBooking(Booking booking) async {
    try {
      await dio.post(
        '/api/bookings',
        data: {
          'eventDate': booking.date.toUtc().toIso8601String(),
          'totalValue': booking.totalValue,
        },
      );
    } on DioException catch (e) {
      throw Exception(
        "Erro no servidor (500): Verifique se os dados são válidos. Detalhes: ${e.message}",
      );
    }
  }

  @override
  Future<List<Booking>> getPendingBookings() async {
    try {
      final response = await dio.get('/api/bookings');
      final List data = response.data;
      return data
          .map((item) => Booking.fromMap(item))
          .where((b) => b.status == BookingStatus.pendente)
          .toList();
    } catch (e) {
      throw Exception("Erro ao carregar solicitações");
    }
  }

  @override
  Future<void> acceptBooking(String id) async {
    await dio.patch('/api/bookings/$id/accept');
  }

  @override
  Future<double> getWalletBalance() async {
    try {
      final response = await dio.get('/api/bookings/my-wallet');
      if (response.data is Map) {
        return (response.data['balance'] as num).toDouble();
      }
      return (response.data as num).toDouble();
    } catch (e) {
      throw Exception("Erro ao buscar saldo da carteira");
    }
  }
}
