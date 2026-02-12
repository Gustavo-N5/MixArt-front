import '../repositories/booking_repository.dart';

class GetWalletBalanceUseCase {
  final BookingRepository repository;
  GetWalletBalanceUseCase(this.repository);

  Future<double> call() async {
    return await repository.getWalletBalance();
  }
}
