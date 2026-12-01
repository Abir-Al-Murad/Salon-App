import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client.dart';
import '../../data/datasources/finance_remote_datasource.dart';
import '../../data/repositories/finance_repository_impl.dart';
import '../../domain/repositories/finance_repository.dart';

final selectedFinanceSalonIdProvider = StateProvider<String?>((ref) => null);

final financeRepositoryProvider = Provider<FinanceRepository>((ref) {
  return FinanceRepositoryImpl(
    FinanceRemoteDatasource(ref.watch(apiClientProvider)),
  );
});

final financeSummaryProvider = FutureProvider.family((ref, String? salonId) {
  return ref.watch(financeRepositoryProvider).getSummary(salonId: salonId);
});

final financeReportProvider = FutureProvider.family((ref, FinanceRange range) {
  return ref
      .watch(financeRepositoryProvider)
      .getReport(from: range.from, to: range.to, salonId: range.salonId);
});

class FinanceRange {
  const FinanceRange(this.from, this.to, {this.salonId});
  final String from;
  final String to;
  final String? salonId;

  @override
  bool operator ==(Object other) =>
      other is FinanceRange &&
      from == other.from &&
      to == other.to &&
      salonId == other.salonId;

  @override
  int get hashCode => Object.hash(from, to, salonId);
}
