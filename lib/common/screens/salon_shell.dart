import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/app_routes_name.dart';
import '../../core/auth/user_role.dart';
import '../../features/auth/presentation/providers/auth_dependencies.dart';
import '../../features/auth/presentation/providers/auth_providers.dart';
import '../widgets/role_chip.dart';



class SalonShell extends ConsumerWidget {
  const SalonShell({required this.location, required this.child, super.key});
  final String location;
  final Widget child;

  static const double _railBreakpoint = 840;
  static const double _extendedBreakpoint = 1200;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(currentRoleProvider).value;
    final destinations = _destinations(role);
    final selected = _selectedIndex(destinations);
    final title = selected == null ? 'Smart Salon' : destinations[selected].label;
    final width = MediaQuery.sizeOf(context).width;
    final useRail = width >= _railBreakpoint;

    Future<void> logout() async {
      await ref.read(authNotifierProvider.notifier).logout();
      if (context.mounted) context.go(AppRoutesName.login);
    }

    final content = SafeArea(child: child);

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: false,
        scrolledUnderElevation: 1,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: RoleChip(role: role),
          ),
          if (!useRail)
            IconButton(
              tooltip: 'Sign out',
              onPressed: logout,
              icon: const Icon(Icons.logout),
            ),
          const SizedBox(width: 4),
        ],
      ),
      drawer: useRail
          ? null
          : NavigationDrawer(
        selectedIndex: selected,
        onDestinationSelected: (i) {
          Navigator.pop(context);
          context.go(destinations[i].route);
        },
        children: _drawerChildren(context, destinations, role, logout),
      ),
      body: useRail
          ? Row(
        children: [
          NavigationRail(
            extended: width >= _extendedBreakpoint,
            selectedIndex: selected,
            labelType: width >= _extendedBreakpoint
                ? NavigationRailLabelType.none
                : NavigationRailLabelType.all,
            onDestinationSelected: (i) =>
                context.go(destinations[i].route),
            leading: const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: _Brand(compact: true),
            ),
            trailing: Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: IconButton(
                    tooltip: 'Sign out',
                    onPressed: logout,
                    icon: const Icon(Icons.logout),
                  ),
                ),
              ),
            ),
            destinations: [
              for (final d in destinations)
                NavigationRailDestination(
                  icon: Icon(d.icon),
                  selectedIcon: Icon(d.activeIcon),
                  label: Text(d.label),
                ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: content),
        ],
      )
          : content,
    );
  }

  int? _selectedIndex(List<_Dest> destinations) {
    int? best;
    var bestLen = -1;
    for (var i = 0; i < destinations.length; i++) {
      final r = destinations[i].route;
      final match = location == r || location.startsWith('$r/');
      if (match && r.length > bestLen) {
        best = i;
        bestLen = r.length;
      }
    }
    return best;
  }

  List<Widget> _drawerChildren(
      BuildContext context,
      List<_Dest> destinations,
      UserRole? role,
      Future<void> Function() logout,
      ) {
    final theme = Theme.of(context);
    final children = <Widget>[
      const Padding(
        padding: EdgeInsets.fromLTRB(28, 24, 16, 8),
        child: _Brand(),
      ),
      const SizedBox(height: 8),
    ];
    String? lastSection;
    for (final d in destinations) {
      if (d.section != lastSection) {
        if (lastSection != null) {
          children.add(
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 28, vertical: 6),
              child: Divider(height: 1),
            ),
          );
        }
        children.add(
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 12, 16, 8),
            child: Text(
              d.section.toUpperCase(),
              style: theme.textTheme.labelSmall?.copyWith(
                letterSpacing: 1.2,
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        );
        lastSection = d.section;
      }
      children.add(
        NavigationDrawerDestination(
          icon: Icon(d.icon),
          selectedIcon: Icon(d.activeIcon),
          label: Text(d.label),
        ),
      );
    }
    children.addAll([
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 28, vertical: 8),
        child: Divider(height: 1),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: OutlinedButton.icon(
          onPressed: logout,
          icon: const Icon(Icons.logout),
          label: const Text('Sign out'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            foregroundColor: theme.colorScheme.error,
          ),
        ),
      ),
    ]);
    return children;
  }

  List<_Dest> _destinations(UserRole? role) {
    const all = <_Dest>[
      _Dest('Overview', 'Dashboard', AppRoutesName.dashboard,
          Icons.dashboard_outlined, Icons.dashboard),
      _Dest('Operations', 'Bookings & queue', AppRoutesName.bookings,
          Icons.confirmation_number_outlined, Icons.confirmation_number),
      _Dest('Operations', 'Catalog', AppRoutesName.catalog,
          Icons.content_cut_outlined, Icons.content_cut),
      _Dest('Operations', 'Inventory', AppRoutesName.inventory,
          Icons.inventory_2_outlined, Icons.inventory_2),
      _Dest('People', 'Staff', AppRoutesName.staff, Icons.groups_outlined,
          Icons.groups),
      _Dest('People', 'Transfers', AppRoutesName.transfers,
          Icons.swap_horiz_outlined, Icons.swap_horiz),
      _Dest('Business', 'Finance', AppRoutesName.finance,
          Icons.payments_outlined, Icons.payments),
      _Dest('Business', 'Reviews', AppRoutesName.reviews, Icons.star_outline,
          Icons.star),
      _Dest('Business', 'Notifications', AppRoutesName.notifications,
          Icons.notifications_outlined, Icons.notifications),
      _Dest('Account', 'My account', AppRoutesName.account,
          Icons.account_circle_outlined, Icons.account_circle),
    ];
    if (role == UserRole.owner) return all;
    if (role == UserRole.manager) {
      return all.where((d) => d.label != 'Notifications').toList();
    }
    const staffAllowed = {
      'Dashboard',
      'Bookings & queue',
      'Reviews',
      'My account',
    };
    return all.where((d) => staffAllowed.contains(d.label)).toList();
  }
}

class _Brand extends StatelessWidget {
  const _Brand({this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final logo = Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(Icons.content_cut, color: scheme.onPrimaryContainer),
    );
    if (compact) return logo;
    return Row(
      children: [
        logo,
        const SizedBox(width: 12),
        const Text(
          'SMART SALON',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2),
        ),
      ],
    );
  }
}


class _Dest {
  const _Dest(this.section, this.label, this.route, this.icon, this.activeIcon);
  final String section;
  final String label;
  final String route;
  final IconData icon;
  final IconData activeIcon;
}