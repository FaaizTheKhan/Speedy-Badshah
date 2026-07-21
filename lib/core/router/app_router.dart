import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'session_notifier.dart';
import '../../shell_scaffolds.dart';
import '../../screens.dart';

import '../../features/customer/customer_home.dart';
import '../../features/customer/customer_cart.dart';
import '../../features/customer/customer_orders.dart';
import '../../features/vendor/vendor_dashboard.dart';
import '../../features/vendor/vendor_menu.dart';
import '../../features/vendor/vendor_earnings.dart';
import '../../screens/customer_profile.dart';
import '../../screens/captain_dispatch.dart';
import '../../screens/captain_earnings.dart';
import '../../screens/captain_profile.dart';

part 'app_router.g.dart';

class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen<AppRole>(
      sessionProvider,
      (_, __) => notifyListeners(),
    );
  }
}

@riverpod
GoRouter router(Ref ref) {
  final notifier = RouterNotifier(ref);

  return GoRouter(
    initialLocation: '/login',
    refreshListenable: notifier,
    redirect: (context, state) {
      final role = ref.read(sessionProvider);
      final isGoingToLogin = state.matchedLocation == '/login';

      if (role == AppRole.guest) {
        return isGoingToLogin ? null : '/login';
      }

      if (isGoingToLogin) {
        if (role == AppRole.customer) return '/customer/home';
        if (role == AppRole.vendor) return '/vendor/dashboard';
        if (role == AppRole.captain) return '/captain/dispatch';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),

      // Customer Hub
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return CustomerShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/customer/home',
                builder: (context, state) => const CustomerHome(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/customer/cart',
                builder: (context, state) => const CustomerCart(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/customer/orders',
                builder: (context, state) => const CustomerOrders(),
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

      // Vendor Hub
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return Scaffold(body: navigationShell, bottomNavigationBar: NavigationBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: navigationShell.goBranch,
            destinations: const [
              NavigationDestination(icon: Icon(Icons.dashboard), label: 'Dashboard'),
              NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Menu'),
              NavigationDestination(icon: Icon(Icons.attach_money), label: 'Earnings'),
            ]
          ));
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/vendor/dashboard',
                builder: (context, state) => const VendorDashboard(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/vendor/menu',
                builder: (context, state) => const VendorMenu(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/vendor/earnings',
                builder: (context, state) => const VendorEarnings(),
              ),
            ],
          ),
        ],
      ),

      // Captain Hub Branches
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
                path: '/captain/wallet',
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
