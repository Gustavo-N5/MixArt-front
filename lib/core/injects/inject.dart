import 'package:mixart_front/features/bookings/domain/repositories/booking_repository_impl.dart';
import 'package:mixart_front/features/bookings/domain/repositories/booking_repository.dart';
import 'package:mixart_front/features/bookings/domain/usecases/accept_booking_usecase.dart';
import 'package:mixart_front/features/bookings/domain/usecases/create_booking_usecase.dart';
import 'package:mixart_front/features/bookings/domain/usecases/get_pending_bookings_usecase.dart';
import 'package:mixart_front/features/bookings/domain/usecases/get_wallet_balance_usecase.dart';
import 'package:mixart_front/features/bookings/presentation/bloc/artist_bloc.dart';
import 'package:mixart_front/features/bookings/presentation/bloc/contractor_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

final getIt = GetIt.instance;

void initInjectors() {
  getIt.registerLazySingleton<Dio>(
    () => Dio(BaseOptions(baseUrl: 'https://mixart-api.onrender.com/')),
  );
  getIt.registerLazySingleton<BookingRepository>(
    () => BookingRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton(() => CreateBookingUseCase(getIt()));
  getIt.registerLazySingleton(() => GetPendingBookingsUseCase(getIt()));
  getIt.registerLazySingleton(() => AcceptBookingUseCase(getIt()));
  getIt.registerLazySingleton(() => GetWalletBalanceUseCase(getIt()));

  getIt.registerFactory(() => ContractorBloc(getIt()));

  getIt.registerFactory(() => ArtistBloc(getIt(), getIt(), getIt()));
}
