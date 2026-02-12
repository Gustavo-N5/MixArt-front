import 'package:mixart_front/features/bookings/domain/usecases/create_booking_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/booking.dart';

abstract class ContractorEvent {}

class SendBookingRequest extends ContractorEvent {
  final Booking booking;
  SendBookingRequest(this.booking);
}

abstract class ContractorState {}

class ContractorInitial extends ContractorState {}

class ContractorLoading extends ContractorState {}

class ContractorSuccess extends ContractorState {}

class ContractorError extends ContractorState {
  final String message;
  ContractorError(this.message);
}

class ContractorBloc extends Bloc<ContractorEvent, ContractorState> {
  final CreateBookingUseCase createUseCase;

  ContractorBloc(this.createUseCase) : super(ContractorInitial()) {
    on<SendBookingRequest>((event, emit) async {
      emit(ContractorLoading());
      try {
        await createUseCase(event.booking);
        emit(ContractorSuccess());
      } catch (e) {
        emit(ContractorError(e.toString()));
      }
    });
  }
}
