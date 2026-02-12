import '../repositories/booking_repository.dart';

class AcceptBookingUseCase {
  final BookingRepository repository;
  AcceptBookingUseCase(this.repository);

  Future<void> call(String id) async {
    return await repository.acceptBooking(id);
  }
}
