import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common/widgets/async_state_view.dart';
import '../../../../common/widgets/section_tile.dart';
import '../../domain/entities/user_entity.dart';
import '../providers/auth_providers.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(authNotifierProvider, (previous, next) {
      final message = next.fetchProfileSuccess ?? next.fetchProfileError;
      if (message != null &&
          message != previous?.fetchProfileSuccess &&
          message != previous?.fetchProfileError) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
        if (next.fetchProfileSuccess != null) ref.invalidate(profileProvider);
      }
    });
    final profile = ref.watch(profileProvider);
    return AsyncStateView(
      value: profile,
      onRetry: () => ref.invalidate(profileProvider),
      data: (user) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          CircleAvatar(
            radius: 38,
            child: Text(
              user.name.isEmpty ? '?' : user.name[0].toUpperCase(),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              user.name,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Center(child: Text(user.role)),
          const SizedBox(height: 24),
          const SectionTitle(title: 'Profile'),
          _InfoTile(label: 'User ID', value: user.userId),
          _InfoTile(label: 'Phone', value: user.phone),
          _InfoTile(
            label: 'Salon',
            value: user.salonId.isEmpty ? 'Not assigned' : user.salonId,
          ),
          _InfoTile(
            label: 'Availability',
            value: user.available ? 'Available' : 'Unavailable',
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => _editProfile(context, ref, user),
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Update profile'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => _changePassword(context, ref),
            icon: const Icon(Icons.lock_reset),
            label: const Text('Change password'),
          ),
        ],
      ),
    );
  }

  Future<void> _editProfile(
    BuildContext context,
    WidgetRef ref,
    UserEntity user,
  ) async {
    final name = TextEditingController(text: user.name);
    final phone = TextEditingController(text: user.phone);
    final password = TextEditingController();
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: phone,
              decoration: const InputDecoration(labelText: 'Phone'),
            ),
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Current password'),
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
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (accepted == true && password.text.isNotEmpty) {
      await ref
          .read(authNotifierProvider.notifier)
          .updateProfile(
            name: name.text.trim(),
            phone: phone.text.trim(),
            password: password.text,
          );
    }
    name.dispose();
    phone.dispose();
    password.dispose();
  }

  Future<void> _changePassword(BuildContext context, WidgetRef ref) async {
    final current = TextEditingController();
    final next = TextEditingController();
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change password'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: current,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Current password'),
            ),
            TextField(
              controller: next,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'New password'),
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
            child: const Text('Update'),
          ),
        ],
      ),
    );
    if (accepted == true && current.text.isNotEmpty && next.text.isNotEmpty) {
      await ref
          .read(authNotifierProvider.notifier)
          .changePassword(current.text, next.text);
    }
    current.dispose();
    next.dispose();
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => ListTile(
    title: Text(label, style: Theme.of(context).textTheme.bodySmall),
    subtitle: Text(value),
  );
}
