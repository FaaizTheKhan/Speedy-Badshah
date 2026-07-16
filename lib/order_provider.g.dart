// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LiveOrders)
final liveOrdersProvider = LiveOrdersProvider._();

final class LiveOrdersProvider
    extends $NotifierProvider<LiveOrders, List<OrderModel>> {
  LiveOrdersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'liveOrdersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$liveOrdersHash();

  @$internal
  @override
  LiveOrders create() => LiveOrders();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<OrderModel> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<OrderModel>>(value),
    );
  }
}

String _$liveOrdersHash() => r'b138252d39f75404ef44e06daf1c1b07d4c0779b';

abstract class _$LiveOrders extends $Notifier<List<OrderModel>> {
  List<OrderModel> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<List<OrderModel>, List<OrderModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<OrderModel>, List<OrderModel>>,
              List<OrderModel>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
