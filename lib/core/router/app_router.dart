import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'session_notifier.dart';
import '../../shell_scaffolds.dart';
import '../../screens.dart';
import '../../screens/customer_booking.dart';
import '../../screens/customer_activity.dart';
import '../../screens/customer_profile.dart';
import '../../screens/captain_dispatch.dart';
import '../../screens/captain_earnings.dart';
import '../../screens/captain_profile.dart';


part 'app_router.g.dart';

/// A bridge class extending [ChangeNotifier] to pipe Riverpod state changes
/// into GoRouter's refreshListenable.
class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen<AppRole>(
      sessionProvider,
      (_, __) => notifyListeners(),
    );
  }
}

/// Provides the GoRouter configuration powered by Riverpod state.
@riverpod
GoRouter router(Ref ref) {
  final notifier = RouterNotifier(ref);

  return GoRouter(
    initialLocation: '/login',
    refreshListenable: notifier,
    redirect: (context, state) {
      final role = ref.read(sessionProvider);
      final isGoingToLogin = state.matchedLocation == '/login';

      // 1. Unauthenticated users are locked to /login
      if (role == AppRole.guest) {
        return isGoingToLogin ? null : '/login';
      }

      // 2. Authenticated users on /login are automatically routed to their hubs
      if (isGoingToLogin) {
        if (role == AppRole.customer) return '/customer/booking';
        if (role == AppRole.captain) return '/captain/dispatch';
      }

      // 3. Customers cannot access paths starting with /captain
      if (role == AppRole.customer && state.matchedLocation.startsWith('/captain')) {
        return '/customer/booking';
      }

      // 4. Captains cannot access paths starting with /customer
      if (role == AppRole.captain && state.matchedLocation.startsWith('/customer')) {
        return '/captain/dispatch';
      }

      // No redirect needed
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),

      // Customer Hub Branches using StatefulShellRoute
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return CustomerShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/customer/booking',
                builder: (context, state) => const CustomerBookingScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/customer/activity',
                builder: (context, state) => const CustomerActivityScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/customer/profile',
                builder: (context, state) => const CustomerProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      // Captain Hub Branches using StatefulShellRoute
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return CaptainShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/captain/dispatch',
                builder: (context, state) => const CaptainDispatchScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/captain/earnings',
                builder: (context, state) => const CaptainEarningsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/captain/profile',
                builder: (context, state) => const CaptainProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
