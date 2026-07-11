import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'session_notifier.dart';

/// The login screen for unauthenticated users.
class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Speedy Badshah - Terminal')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                ref.read(sessionNotifierProvider.notifier).switchRole(AppRole.customer);
              },
              child: const Text('Login as Customer'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ref.read(sessionNotifierProvider.notifier).switchRole(AppRole.captain);
              },
              child: const Text('Login as Captain'),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Customer Screens ---

class CustomerBookingScreen extends StatelessWidget {
  const CustomerBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Delivery')),
      body: const Center(child: Text('Customer Booking Form')),
    );
  }
}

class CustomerActivityScreen extends StatelessWidget {
  const CustomerActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Activity')),
      body: const Center(child: Text('Customer Activity & Tracking')),
    );
  }
}

class CustomerProfileScreen extends ConsumerWidget {
  const CustomerProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customer Profile')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            ref.read(sessionNotifierProvider.notifier).switchRole(AppRole.guest);
          },
          child: const Text('Logout'),
        ),
      ),
    );
  }
}

// --- Captain Screens ---

class CaptainDispatchScreen extends StatelessWidget {
  const CaptainDispatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dispatch Feed')),
      body: const Center(child: Text('Captain Live Orders')),
    );
  }
}

class CaptainEarningsScreen extends StatelessWidget {
  const CaptainEarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Earnings')),
      body: const Center(child: Text('Captain Earnings Dashboard')),
    );
  }
}

class CaptainProfileScreen extends ConsumerWidget {
  const CaptainProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Captain Profile')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            ref.read(sessionNotifierProvider.notifier).switchRole(AppRole.guest);
          },
          child: const Text('Logout'),
        ),
      ),
    );
  }
}
