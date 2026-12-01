import 'package:equatable/equatable.dart';

class TicketEntity extends Equatable {
  const TicketEntity({
    required this.id,
    required this.bookingId,
    required this.cutterId,
    required this.date,
    required this.personName,
    required this.serial,
    required this.status,
    required this.minutes,
    required this.price,
    required this.services,
  });

  final String id;
  final String bookingId;
  final String cutterId;
  final String date;
  final String personName;
  final int serial;
  final String status;
  final int minutes;
  final String price;
  final List<Map<String, dynamic>> services;

  @override
  List<Object?> get props => [
    id,
    bookingId,
    cutterId,
    date,
    personName,
    serial,
    status,
    minutes,
    price,
    services,
  ];
}
