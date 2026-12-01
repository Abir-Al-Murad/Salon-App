import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notifiers/catalog_notifier.dart';
import '../states/catalog_state.dart';

export 'catalog_dependencies.dart';

final catalogNotifierProvider = NotifierProvider<CatalogNotifier, CatalogState>(
  CatalogNotifier.new,
);
