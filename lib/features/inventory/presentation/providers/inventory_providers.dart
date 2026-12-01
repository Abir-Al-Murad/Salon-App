import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notifiers/inventory_notifier.dart';
import '../states/inventory_state.dart';

export 'inventory_dependencies.dart';

final inventoryNotifierProvider =
    NotifierProvider<InventoryNotifier, InventoryState>(InventoryNotifier.new);
