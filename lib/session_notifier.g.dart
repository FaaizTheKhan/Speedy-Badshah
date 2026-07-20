// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A Riverpod Notifier that manages the current user session and role.
/// Defaults to [AppRole.guest] when unauthenticated.

@ProviderFor(SessionNotifier)
final sessionProvider = SessionNotifierProvider._();

/// A Riverpod Notifier that manages the current user session and role.
/// Defaults to [AppRole.guest] when unauthenticated.
final class SessionNotifierProvider
    extends $NotifierProvider<SessionNotifier, AppRole> {
  /// A Riverpod Notifier that manages the current user session and role.
  /// Defaults to [AppRole.guest] when unauthenticated.
  SessionNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionNotifierHash();

  @$internal
  @override
  SessionNotifier create() => SessionNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppRole value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppRole>(value),
    );
  }
}

String _$sessionNotifierHash() => r'713ddd0f227d765853674b45734a0a2c5e40c46b';

/// A Riverpod Notifier that manages the current user session and role.
/// Defaults to [AppRole.guest] when unauthenticated.

abstract class _$SessionNotifier extends $Notifier<AppRole> {
  AppRole build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AppRole, AppRole>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppRole, AppRole>,
              AppRole,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
