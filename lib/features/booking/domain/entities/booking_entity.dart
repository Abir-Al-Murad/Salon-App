import 'package:equatable/equatable.dart';

import 'ticket_entity.dart';

class BookingEntity extends Equatable {
  const BookingEntity({
    required this.id,
    required this.date,
    required this.accessToken,
    required this.tickets,
  });

  final String id;
  final String date;
  final String? accessToken;
  final List<TicketEntity> tickets;

  @override
  List<Object?> get props => [id, date, accessToken, tickets];
}
