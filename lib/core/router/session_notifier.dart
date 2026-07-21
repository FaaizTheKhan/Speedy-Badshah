import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_notifier.g.dart';

/// Enum representing the roles available in the Speedy Badshah app.
enum AppRole { guest, customer, vendor, captain }

/// A Riverpod Notifier that manages the current user session and role.
/// Defaults to [AppRole.guest] when unauthenticated.
@riverpod
class SessionNotifier extends _$SessionNotifier {
  @override
  AppRole build() {
    // Initial state is guest
    return AppRole.guest;
  }

  /// Updates the current role dynamically, triggering a state change
  /// that our router will listen to and redirect appropriately.
  void switchRole(AppRole newRole) {
    state = newRole;
  }
}
