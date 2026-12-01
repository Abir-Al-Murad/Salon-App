import 'package:flutter/material.dart';

import '../../core/auth/user_role.dart';
import '../../core/services/auth_storage.dart';

/// Displays [child] only when the saved session role has [permission].
/// This is a UI convenience; the API must still enforce authorization.
class PermissionGate extends StatelessWidget {
  const PermissionGate({
    required this.permission,
    required this.child,
    this.fallback = const SizedBox.shrink(),
    super.key,
  });

  final AppPermission permission;
  final Widget child;
  final Widget fallback;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<UserRole?>(
      future: AuthStorage.instance.getUserRole(),
      builder: (context, snapshot) {
        final role = snapshot.data;
        if (snapshot.connectionState != ConnectionState.done) {
          return const SizedBox.shrink();
        }
        return role?.can(permission) == true ? child : fallback;
      },
    );
  }
}
