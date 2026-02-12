import '../entities/booking.dart';
import '../repositories/booking_repository.dart';

class GetPendingBookingsUseCase {
  final BookingRepository repository;
  GetPendingBookingsUseCase(this.repository);

  Future<List<Booking>> call() async {
    return await repository.getPendingBookings();
  }
}
