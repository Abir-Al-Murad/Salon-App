import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notifiers/booking_notifier.dart';
import '../states/booking_state.dart';

export 'booking_dependencies.dart';

final bookingNotifierProvider = NotifierProvider<BookingNotifier, BookingState>(
  BookingNotifier.new,
);
