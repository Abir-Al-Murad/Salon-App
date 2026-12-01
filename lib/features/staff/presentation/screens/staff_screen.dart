import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common/widgets/async_state_view.dart';
import '../../../../common/widgets/app_button.dart';
import '../../../../common/widgets/empty_state.dart';
import '../../../../common/widgets/status_chip.dart';
import '../../../../core/auth/user_role.dart';
import '../../../auth/presentation/providers/auth_dependencies.dart';
import '../providers/staff_dependencies.dart';
import '../providers/staff_providers.dart';

class StaffScreen extends ConsumerWidget {
  const StaffScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(staffNotifierProvider, (previous, next) {
      final message = next.success ?? next.error;
      if (message != null &&
          message != previous?.success &&
          message != previous?.error) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    });
    final role = ref.watch(currentRoleProvider).value;
    final staff = ref.watch(staffListProvider);
    final action = ref.watch(staffNotifierProvider);
    return Column(
      children: [
        if (role == UserRole.owner || role == UserRole.manager)
          Padding(
            padding: const EdgeInsets.all(16),
            child: AppButton(
              label: 'Add staff member',
              icon: Icons.person_add_alt_1,
              loading: action.isLoading,
              onPressed: () => _create(context, ref, role!),
            ),
          ),
        Expanded(
          child: AsyncStateView(
            value: staff,
            onRetry: () => ref.invalidate(staffListProvider),
            isEmpty: (items) => items.isEmpty,
            empty: const EmptyState(
              title: 'No staff found',
              message: 'Add a manager or cutter to this salon.',
              icon: Icons.groups_outlined,
            ),
            data: (items) => RefreshIndicator(
              onRefresh: () async => ref.invalidate(staffListProvider),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final member = items[index];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text(
                          member.name.isEmpty
                              ? '?'
                              : member.name[0].toUpperCase(),
                        ),
                      ),
                      title: Text(member.name),
                      subtitle: Text('${member.userId} · ${member.phone}'),
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'deactivate')
                            ref
                                .read(staffNotifierProvider.notifier)
                                .deactivate(member.id);
                          if (value == 'available')
                            ref.read(staffNotifierProvider.notifier).update(
                              member.id,
                              {'available': !member.available},
                            );
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: 'available',
                            child: Text(
                              member.available
                                  ? 'Mark unavailable'
                                  : 'Mark available',
                            ),
                          ),
                          if (member.active)
                            const PopupMenuItem(
                              value: 'deactivate',
                              child: Text('Deactivate'),
                            ),
                        ],
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(member.role),
                            const SizedBox(height: 4),
                            StatusChip(
                              status: member.active ? 'ACTIVE' : 'INACTIVE',
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _create(
    BuildContext context,
    WidgetRef ref,
    UserRole role,
  ) async {
    final userId = TextEditingController();
    final name = TextEditingController();
    final phone = TextEditingController();
    final password = TextEditingController();
    final salonId = TextEditingController();
    final assignedSalonId = role == UserRole.manager
        ? (await ref.read(profileProvider.future)).salonId
        : null;
    var staffRole = 'CUTTER';
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Create staff account'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: userId,
                  decoration: const InputDecoration(labelText: 'User ID'),
                ),
                TextField(
                  controller: name,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                TextField(
                  controller: phone,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Phone'),
                ),
                TextField(
                  controller: password,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Temporary password',
                  ),
                ),
                if (role == UserRole.owner)
                  TextField(
                    controller: salonId,
                    decoration: const InputDecoration(labelText: 'Salon ID'),
                  ),
                if (role == UserRole.owner)
                  DropdownButtonFormField<String>(
                    initialValue: staffRole,
                    decoration: const InputDecoration(labelText: 'Role'),
                    items: const [
                      DropdownMenuItem(
                        value: 'MANAGER',
                        child: Text('Manager'),
                      ),
                      DropdownMenuItem(value: 'CUTTER', child: Text('Cutter')),
                    ],
                    onChanged: (value) =>
                        setState(() => staffRole = value ?? 'CUTTER'),
                  ),
              ],
            ),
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
      ),
    );
    if (accepted == true) {
      await ref.read(staffNotifierProvider.notifier).create({
        'userId': userId.text.trim(),
        'name': name.text.trim(),
        'phone': phone.text.trim(),
        'password': password.text,
        'role': role == UserRole.manager ? 'CUTTER' : staffRole,
        'salonId': assignedSalonId ?? salonId.text.trim(),
      });
    }
    userId.dispose();
    name.dispose();
    phone.dispose();
    password.dispose();
    salonId.dispose();
  }
}
