import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client.dart';
import '../../data/datasources/booking_remote_datasource.dart';
import '../../data/repositories/booking_repository_impl.dart';
import '../../domain/repositories/booking_repository.dart';

final bookingRepositoryProvider = Provider<BookingRepository>((ref) {
  return BookingRepositoryImpl(
    BookingRemoteDatasource(ref.watch(apiClientProvider)),
  );
});

final staffQueueProvider = FutureProvider((ref) {
  return ref.watch(bookingRepositoryProvider).getStaffQueue();
});

final cutterQueueProvider = FutureProvider.family((ref, String cutterId) {
  return ref.watch(bookingRepositoryProvider).getCutterQueue(cutterId);
});
