import 'package:mixart_front/features/bookings/domain/usecases/get_pending_bookings_usecase.dart';
import 'package:mixart_front/features/bookings/domain/usecases/accept_booking_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mixart_front/features/bookings/domain/usecases/get_wallet_balance_usecase.dart';
import '../../domain/entities/booking.dart';

abstract class ArtistEvent {}

class LoadPendingBookings extends ArtistEvent {}

class AcceptBookingRequest extends ArtistEvent {
  final String id;
  AcceptBookingRequest(this.id);
}

abstract class ArtistState {}

class ArtistInitial extends ArtistState {}

class ArtistLoading extends ArtistState {}

class ArtistLoaded extends ArtistState {
  final List<Booking> bookings;

  final double walletBalance;
  ArtistLoaded({required this.bookings, required this.walletBalance});
}

class ArtistError extends ArtistState {
  final String message;
  ArtistError(this.message);
}

class ArtistBloc extends Bloc<ArtistEvent, ArtistState> {
  final GetPendingBookingsUseCase getPending;
  final AcceptBookingUseCase accept;
  final GetWalletBalanceUseCase getWalletBalance;

  ArtistBloc(this.getPending, this.accept, this.getWalletBalance)
    : super(ArtistInitial()) {
    on<LoadPendingBookings>((event, emit) async {
      emit(ArtistLoading());
      try {
        final results = await Future.wait([
          getPending.call(),
          getWalletBalance.call(),
        ]);

        emit(
          ArtistLoaded(
            bookings: results[0] as List<Booking>,
            walletBalance: results[1] as double,
          ),
        );
      } catch (e) {
        emit(ArtistError("Erro ao carregar dados do artista"));
      }
    });

    on<AcceptBookingRequest>((event, emit) async {
      try {
        await accept.call(event.id);

        final results = await Future.wait([
          getPending.call(),
          getWalletBalance.call(),
        ]);

        emit(
          ArtistLoaded(
            bookings: results[0] as List<Booking>,
            walletBalance: results[1] as double,
          ),
        );
      } catch (e) {
        emit(ArtistError("Erro ao confirmar show. Verifique sua conexão."));
      }
    });
  }
}
