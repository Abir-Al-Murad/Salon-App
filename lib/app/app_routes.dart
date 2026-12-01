import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../common/screens/salon_shell.dart';
import '../features/auth/presentation/screens/forgot_password_screen.dart';
import '../features/auth/presentation/screens/account_screen.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/splash_screen.dart';
import '../features/booking/presentation/screens/bookings_screen.dart';
import '../features/catalog/presentation/screens/catalog_screen.dart';
import '../features/catalog/presentation/screens/service_details_screen.dart';
import '../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../features/finance/presentation/screens/finance_screen.dart';
import '../features/inventory/presentation/screens/inventory_screen.dart';
import '../features/notifications/presentation/screens/notifications_screen.dart';
import '../features/reviews/presentation/screens/reviews_screen.dart';
import '../features/staff/presentation/screens/staff_screen.dart';
import '../features/transfers/presentation/screens/transfers_screen.dart';
import 'app_routes_name.dart';

class AppRoutes {
  const AppRoutes._();

  static final rootNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutesName.splash,
    routes: [
      GoRoute(
        path: AppRoutesName.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutesName.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutesName.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutesName.serviceDetails,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;

          final serviceId = extra?['serviceId'] as String?;
          final serviceType = extra?['serviceType'] as String?;

          if (serviceId == null || serviceType == null) {
            return const CatalogScreen();
          }

          return ServiceDetailsScreen(
            serviceId: serviceId,
            serviceType: serviceType,
          );
        },
      ),
      ShellRoute(
        builder: (context, state, child) =>
            SalonShell(location: state.uri.path, child: child),
        routes: [
          GoRoute(
            path: AppRoutesName.dashboard,
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: AppRoutesName.account,
            builder: (context, state) => const AccountScreen(),
          ),
          GoRoute(
            path: AppRoutesName.bookings,
            builder: (context, state) => const BookingsScreen(),
          ),
          GoRoute(
            path: AppRoutesName.catalog,
            builder: (context, state) => const CatalogScreen(),
          ),
          GoRoute(
            path: AppRoutesName.staff,
            builder: (context, state) => const StaffScreen(),
          ),
          GoRoute(
            path: AppRoutesName.transfers,
            builder: (context, state) => const TransfersScreen(),
          ),
          GoRoute(
            path: AppRoutesName.finance,
            builder: (context, state) => const FinanceScreen(),
          ),
          GoRoute(
            path: AppRoutesName.inventory,
            builder: (context, state) => const InventoryScreen(),
          ),
          GoRoute(
            path: AppRoutesName.reviews,
            builder: (context, state) => const ReviewsScreen(),
          ),
          GoRoute(
            path: AppRoutesName.notifications,
            builder: (context, state) => const NotificationsScreen(),
          ),
        ],
      ),
    ],
  );
}
