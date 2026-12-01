import '../entities/booking_entity.dart';
import '../entities/queue_estimate_entity.dart';
import '../entities/ticket_entity.dart';
import '../repositories/booking_repository.dart';

class CreateBookingUseCase {
  const CreateBookingUseCase(this._repository);
  final BookingRepository _repository;
  Future<BookingEntity> call(Map<String, dynamic> booking) =>
      _repository.createBooking(booking);
}

class CreateManualBookingUseCase {
  const CreateManualBookingUseCase(this._repository);
  final BookingRepository _repository;
  Future<BookingEntity> call(Map<String, dynamic> booking) =>
      _repository.createManualBooking(booking);
}

class GetBookingUseCase {
  const GetBookingUseCase(this._repository);
  final BookingRepository _repository;
  Future<BookingEntity> call(String id, String bookingToken) =>
      _repository.getBooking(id, bookingToken);
}

class GetCutterQueueUseCase {
  const GetCutterQueueUseCase(this._repository);
  final BookingRepository _repository;
  Future<QueueEstimateEntity> call(String cutterId, {String? date}) =>
      _repository.getCutterQueue(cutterId, date: date);
}

class GetStaffQueueUseCase {
  const GetStaffQueueUseCase(this._repository);
  final BookingRepository _repository;
  Future<List<TicketEntity>> call({String? date}) =>
      _repository.getStaffQueue(date: date);
}

class CheckInTicketUseCase {
  const CheckInTicketUseCase(this._repository);
  final BookingRepository _repository;
  Future<void> call(String ticketId, {String? bookingToken}) =>
      _repository.checkInTicket(ticketId, bookingToken: bookingToken);
}

class CallTicketUseCase {
  const CallTicketUseCase(this._repository);
  final BookingRepository _repository;
  Future<void> call(String ticketId) => _repository.callTicket(ticketId);
}

class StartTicketUseCase {
  const StartTicketUseCase(this._repository);
  final BookingRepository _repository;
  Future<void> call(String ticketId) => _repository.startTicket(ticketId);
}

class CompleteTicketUseCase {
  const CompleteTicketUseCase(this._repository);
  final BookingRepository _repository;
  Future<void> call(String ticketId) => _repository.completeTicket(ticketId);
}

class CompleteTicketServiceUseCase {
  const CompleteTicketServiceUseCase(this._repository);
  final BookingRepository _repository;
  Future<void> call(String ticketId, String serviceId) =>
      _repository.completeTicketService(ticketId, serviceId);
}

class UpdateTicketServicesUseCase {
  const UpdateTicketServicesUseCase(this._repository);
  final BookingRepository _repository;
  Future<void> call(
    String ticketId,
    List<String> serviceIds, {
    String? bookingToken,
  }) => _repository.updateTicketServices(
    ticketId,
    serviceIds,
    bookingToken: bookingToken,
  );
}

class CancelTicketUseCase {
  const CancelTicketUseCase(this._repository);
  final BookingRepository _repository;
  Future<void> call(String ticketId, {String? bookingToken}) =>
      _repository.cancelTicket(ticketId, bookingToken: bookingToken);
}
