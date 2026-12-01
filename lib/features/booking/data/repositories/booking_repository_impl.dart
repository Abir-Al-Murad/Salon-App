import '../../domain/entities/booking_entity.dart';
import '../../domain/entities/queue_estimate_entity.dart';
import '../../domain/entities/ticket_entity.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/booking_remote_datasource.dart';
import '../models/booking_model.dart';
import '../models/queue_estimate_model.dart';
import '../models/ticket_model.dart';

class BookingRepositoryImpl implements BookingRepository {
  const BookingRepositoryImpl(this._remote);
  final BookingRemoteDatasource _remote;

  @override
  Future<BookingEntity> createBooking(Map<String, dynamic> booking) async =>
      BookingModel.fromJson(await _remote.createBooking(booking));

  @override
  Future<BookingEntity> createManualBooking(
    Map<String, dynamic> booking,
  ) async => BookingModel.fromJson(await _remote.createManualBooking(booking));

  @override
  Future<BookingEntity> getBooking(String id, String bookingToken) async =>
      BookingModel.fromJson(await _remote.getBooking(id, bookingToken));

  @override
  Future<QueueEstimateEntity> getCutterQueue(
    String cutterId, {
    String? date,
  }) async => QueueEstimateModel.fromJson(
    await _remote.getCutterQueue(cutterId, date: date),
  );

  @override
  Future<List<TicketEntity>> getStaffQueue({String? date}) async =>
      (await _remote.getStaffQueue(
        date: date,
      )).map(TicketModel.fromJson).toList();

  @override
  Future<void> checkInTicket(String ticketId, {String? bookingToken}) =>
      _remote.checkInTicket(ticketId, bookingToken: bookingToken);

  @override
  Future<void> callTicket(String ticketId) => _remote.callTicket(ticketId);

  @override
  Future<void> startTicket(String ticketId) => _remote.startTicket(ticketId);

  @override
  Future<void> completeTicket(String ticketId) =>
      _remote.completeTicket(ticketId);

  @override
  Future<void> completeTicketService(String ticketId, String serviceId) =>
      _remote.completeTicketService(ticketId, serviceId);

  @override
  Future<void> updateTicketServices(
    String ticketId,
    List<String> serviceIds, {
    String? bookingToken,
  }) => _remote.updateTicketServices(
    ticketId,
    serviceIds,
    bookingToken: bookingToken,
  );

  @override
  Future<void> cancelTicket(String ticketId, {String? bookingToken}) =>
      _remote.cancelTicket(ticketId, bookingToken: bookingToken);
}
