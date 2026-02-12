import '../entities/booking.dart';

abstract class BookingRepository {
  Future<void> createBooking(Booking booking);
  Future<List<Booking>> getPendingBookings();
  Future<void> acceptBooking(String id);
  Future<double> getWalletBalance();
}
