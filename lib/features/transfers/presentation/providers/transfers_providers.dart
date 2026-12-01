import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notifiers/transfers_notifier.dart';
import '../states/transfers_state.dart';

export 'transfers_dependencies.dart';

final transfersNotifierProvider =
    NotifierProvider<TransfersNotifier, TransfersState>(TransfersNotifier.new);
