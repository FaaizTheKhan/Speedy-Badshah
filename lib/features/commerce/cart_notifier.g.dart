// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CartNotifier)
final cartProvider = CartNotifierProvider._();

final class CartNotifierProvider
    extends $NotifierProvider<CartNotifier, List<MenuItem>> {
  CartNotifierProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'cartProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$cartNotifierHash();

  @$internal
  @override
  CartNotifier create() => CartNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<MenuItem> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<MenuItem>>(value),
    );
  }
}

String _$cartNotifierHash() => r'dce4f363389186dc3ef3d8affab4422b600a11aa';

abstract class _$CartNotifier extends $Notifier<List<MenuItem>> {
  List<MenuItem> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<List<MenuItem>, List<MenuItem>>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<List<MenuItem>, List<MenuItem>>,
        List<MenuItem>,
        Object?,
        Object?>;
    element.handleCreate(ref, build);
  }
}
