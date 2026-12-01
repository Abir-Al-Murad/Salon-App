import '../../domain/entities/booking_entity.dart';
import 'ticket_model.dart';

class BookingModel extends BookingEntity {
  const BookingModel({
    required super.id,
    required super.date,
    super.accessToken,
    required super.tickets,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) => BookingModel(
    id: json['id'] as String,
    date: json['date']?.toString() ?? '',
    accessToken: json['accessToken'] as String?,
    tickets: (json['tickets'] as List? ?? const [])
        .map(
          (ticket) =>
              TicketModel.fromJson(Map<String, dynamic>.from(ticket as Map)),
        )
        .toList(),
  );
}
