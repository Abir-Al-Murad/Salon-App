import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notifiers/staff_notifier.dart';
import '../states/staff_state.dart';

export 'staff_dependencies.dart';

final staffNotifierProvider = NotifierProvider<StaffNotifier, StaffState>(
  StaffNotifier.new,
);
