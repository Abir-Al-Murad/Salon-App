import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notifiers/finance_notifier.dart';
import '../states/finance_state.dart';

export 'finance_dependencies.dart';

final financeNotifierProvider = NotifierProvider<FinanceNotifier, FinanceState>(
  FinanceNotifier.new,
);
