import '../entities/booking_entity.dart';
import '../entities/queue_estimate_entity.dart';
import '../entities/ticket_entity.dart';

abstract interface class BookingRepository {
  Future<BookingEntity> createBooking(Map<String, dynamic> booking);
  Future<BookingEntity> createManualBooking(Map<String, dynamic> booking);
  Future<BookingEntity> getBooking(String bookingId, String bookingToken);
  Future<QueueEstimateEntity> getCutterQueue(String cutterId, {String? date});
  Future<List<TicketEntity>> getStaffQueue({String? date});
  Future<void> checkInTicket(String ticketId, {String? bookingToken});
  Future<void> callTicket(String ticketId);
  Future<void> startTicket(String ticketId);
  Future<void> completeTicket(String ticketId);
  Future<void> completeTicketService(String ticketId, String serviceId);
  Future<void> updateTicketServices(
    String ticketId,
    List<String> serviceIds, {
    String? bookingToken,
  });
  Future<void> cancelTicket(String ticketId, {String? bookingToken});
}
