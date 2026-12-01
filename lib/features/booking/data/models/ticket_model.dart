import '../../domain/entities/ticket_entity.dart';

class TicketModel extends TicketEntity {
  const TicketModel({
    required super.id,
    required super.bookingId,
    required super.cutterId,
    required super.date,
    required super.personName,
    required super.serial,
    required super.status,
    required super.minutes,
    required super.price,
    required super.services,
  });

  factory TicketModel.fromJson(Map<String, dynamic> json) => TicketModel(
    id: json['id'] as String,
    bookingId: json['bookingId'] as String? ?? '',
    cutterId: json['cutterId'] as String? ?? '',
    date: json['date']?.toString() ?? '',
    personName: json['personName'] as String? ?? '',
    serial: (json['serial'] as num?)?.toInt() ?? 0,
    status: json['status'] as String? ?? 'UNKNOWN',
    minutes: (json['minutes'] as num?)?.toInt() ?? 0,
    price: (json['price'] ?? json['total'] ?? '0').toString(),
    services: (json['lines'] as List? ?? const [])
        .map((line) => Map<String, dynamic>.from(line as Map))
        .toList(),
  );
}
