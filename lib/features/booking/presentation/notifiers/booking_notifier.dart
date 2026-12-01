import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/booking_repository.dart';
import '../providers/booking_dependencies.dart';
import '../states/booking_state.dart';

class BookingNotifier extends Notifier<BookingState> {
  BookingRepository get _repository => ref.read(bookingRepositoryProvider);

  @override
  BookingState build() => const BookingState();

  Future<void> createBooking(Map<String, dynamic> input) => _run(
    () => _repository.createBooking(input),
    'Booking created.',
    refreshQueue: true,
  );

  Future<void> createManualBooking(Map<String, dynamic> input) => _run(
    () => _repository.createManualBooking(input),
    'Manual booking created.',
    refreshQueue: true,
  );

  Future<void> checkIn(String ticketId, {String? bookingToken}) => _run(
    () => _repository.checkInTicket(ticketId, bookingToken: bookingToken),
    'Customer checked in.',
    refreshQueue: true,
  );

  Future<void> call(String ticketId) => _run(
    () => _repository.callTicket(ticketId),
    'Ticket called.',
    refreshQueue: true,
  );

  Future<void> start(String ticketId) => _run(
    () => _repository.startTicket(ticketId),
    'Ticket started.',
    refreshQueue: true,
  );

  Future<void> complete(String ticketId) => _run(
    () => _repository.completeTicket(ticketId),
    'Ticket completed.',
    refreshQueue: true,
  );

  Future<void> cancel(String ticketId, {String? bookingToken}) => _run(
    () => _repository.cancelTicket(ticketId, bookingToken: bookingToken),
    'Ticket cancelled.',
    refreshQueue: true,
  );

  Future<void> _run(
    Future<Object?> Function() operation,
    String message, {
    bool refreshQueue = false,
  }) async {
    state = const BookingState(isLoading: true);
    try {
      final value = await operation();
      state = BookingState(success: message, value: value);
      if (refreshQueue) ref.invalidate(staffQueueProvider);
    } catch (error) {
      state = BookingState(error: error.toString());
    }
  }
}
