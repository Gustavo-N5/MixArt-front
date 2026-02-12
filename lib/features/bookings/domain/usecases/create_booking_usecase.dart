import '../repositories/booking_repository.dart';
import '../entities/booking.dart';

class CreateBookingUseCase {
  final BookingRepository repository;
  CreateBookingUseCase(this.repository);

  Future<void> call(Booking booking) async {
    if (booking.totalValue <= 0) {
      throw Exception("O valor deve ser maior que zero");
    }
    return await repository.createBooking(booking);
  }
}
