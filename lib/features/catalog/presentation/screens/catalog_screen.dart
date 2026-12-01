import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/app_routes_name.dart';
import '../../../../common/widgets/async_state_view.dart';
import '../../../../common/widgets/app_button.dart';
import '../../../../common/widgets/empty_state.dart';
import '../../../../common/widgets/section_tile.dart';
import '../../../../core/auth/user_role.dart';
import '../../../auth/presentation/providers/auth_dependencies.dart';
import '../providers/catalog_dependencies.dart';
import '../providers/catalog_providers.dart';

class CatalogScreen extends ConsumerWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(catalogNotifierProvider, (previous, next) {
      final message = next.success ?? next.error;
      if (message != null &&
          message != previous?.success &&
          message != previous?.error) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    });
    final salons = ref.watch(salonsProvider);
    final role = ref.watch(currentRoleProvider).value;
    return AsyncStateView(
      value: salons,
      onRetry: () => ref.invalidate(salonsProvider),
      isEmpty: (items) => items.isEmpty,
      empty: EmptyState(
        title: 'No salons yet',
        message: 'Add a salon to manage its services and cutters.',
        icon: Icons.storefront_outlined,
        buttonText: role == UserRole.owner ? 'Add salon' : null,
        onPressed: role == UserRole.owner
            ? () => _createSalon(context, ref)
            : null,
      ),
      data: (items) {
        final selected = ref.watch(selectedCatalogSalonIdProvider);
        final salon = items.any((item) => item.id == selected)
            ? items.firstWhere((item) => item.id == selected)
            : items.first;
        final services = ref.watch(salonServicesProvider(salon.id));
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      key: ValueKey(salon.id),
                      initialValue: salon.id,
                      decoration: const InputDecoration(labelText: 'Salon'),
                      items: [
                        for (final item in items)
                          DropdownMenuItem(
                            value: item.id,
                            child: Text(item.name),
                          ),
                      ],
                      onChanged: (value) =>
                          ref
                                  .read(selectedCatalogSalonIdProvider.notifier)
                                  .state =
                              value,
                    ),
                  ),
                  if (role == UserRole.owner) ...[
                    const SizedBox(width: 8),
                    IconButton.filledTonal(
                      onPressed: () => _createSalon(context, ref),
                      icon: const Icon(Icons.add_business),
                      tooltip: 'Add salon',
                    ),
                  ],
                ],
              ),
            ),
            Expanded(
              child: AsyncStateView(
                value: services,
                onRetry: () => ref.invalidate(salonServicesProvider(salon.id)),
                isEmpty: (items) => items.isEmpty,
                empty: const EmptyState(
                  title: 'No services',
                  message: 'Add services to make them available for booking.',
                  icon: Icons.content_cut_outlined,
                ),
                data: (items) => ListView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  children: [
                    SectionTitle(
                      title: 'Services',
                      subtitle: '${items.length} available',
                    ),
                    const SizedBox(height: 8),
                    for (final service in items)
                      Card(
                        child: ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.content_cut_outlined),
                          ),
                          title: Text(service.name),
                          subtitle: Text(
                            '${service.minutes} min · ${service.price}',
                          ),
                          trailing: UserRole.owner == role || UserRole.manager == role
                              ? IconButton(
                            tooltip: 'Archive service',
                            icon: const Icon(Icons.archive_outlined),
                            onPressed:
                                role == UserRole.owner ||
                                    role == UserRole.manager
                                ? () => ref
                                      .read(catalogNotifierProvider.notifier)
                                      .archiveService(salon.id, service.id)
                                : null,
                          ):IconButton(onPressed: (){
                            // Navigate to service details or edit page
                            context.push(
                              AppRoutesName.serviceDetails,
                              extra: {
                                'serviceId': service.id,
                                'serviceType': 'haircut', //TODO : Replace with actual service type if available
                              },
                            );
                          }, icon: const Icon(Icons.arrow_forward_ios_outlined),),
                        ),
                      ),
                    if (role == UserRole.owner || role == UserRole.manager) ...[
                      const SizedBox(height: 12),
                      AppButton(
                        label: 'Add service',
                        icon: Icons.add,
                        expanded: false,
                        onPressed: () => _createService(context, ref, salon.id),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _createSalon(BuildContext context, WidgetRef ref) async {
    final name = TextEditingController();
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New salon'),
        content: TextField(
          controller: name,
          decoration: const InputDecoration(labelText: 'Salon name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Create'),
          ),
        ],
      ),
    );
    if (accepted == true && name.text.trim().isNotEmpty) {
      await ref
          .read(catalogNotifierProvider.notifier)
          .createSalon(name.text.trim());
    }
    name.dispose();
  }

  Future<void> _createService(
    BuildContext context,
    WidgetRef ref,
    String salonId,
  ) async {
    final name = TextEditingController();
    final price = TextEditingController();
    final minutes = TextEditingController(text: '30');
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New service'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: price,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Price'),
            ),
            TextField(
              controller: minutes,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Duration (minutes)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Create'),
          ),
        ],
      ),
    );
    if (accepted == true &&
        name.text.trim().isNotEmpty &&
        price.text.trim().isNotEmpty) {
      await ref.read(catalogNotifierProvider.notifier).createService(salonId, {
        'name': name.text.trim(),
        'price': price.text.trim(),
        'minutes': int.tryParse(minutes.text) ?? 30,
        'active': true,
      });
    }
    name.dispose();
    price.dispose();
    minutes.dispose();
  }
}
