import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notifiers/dashboard_notifier.dart';
import '../states/dashboard_state.dart';

export 'dashboard_dependencies.dart';

final dashboardNotifierProvider =
    NotifierProvider<DashboardNotifier, DashboardState>(DashboardNotifier.new);
