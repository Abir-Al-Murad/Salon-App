import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/auth/user_role.dart';

class RoleChip extends StatelessWidget {
  const RoleChip({super.key, required this.role});
  final UserRole? role;

  @override
  Widget build(BuildContext context) {
    if (role == null) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    final label = role == UserRole.owner
        ? 'Owner'
        : role == UserRole.manager
        ? 'Manager'
        : 'Staff';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.secondaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: scheme.onSecondaryContainer,
        ),
      ),
    );
  }
}