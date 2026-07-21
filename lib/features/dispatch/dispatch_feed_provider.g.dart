// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispatch_feed_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Listens for orders marked 'broadcasted'.
/// In a production environment with GeoFlutterFire or Geohashes,
/// this query would also filter by proximity to the Captain's location.

@ProviderFor(dispatchFeed)
final dispatchFeedProvider = DispatchFeedProvider._();

/// Listens for orders marked 'broadcasted'.
/// In a production environment with GeoFlutterFire or Geohashes,
/// this query would also filter by proximity to the Captain's location.

final class DispatchFeedProvider extends $FunctionalProvider<
        AsyncValue<List<OrderModel>>,
        List<OrderModel>,
        Stream<List<OrderModel>>>
    with $FutureModifier<List<OrderModel>>, $StreamProvider<List<OrderModel>> {
  /// Listens for orders marked 'broadcasted'.
  /// In a production environment with GeoFlutterFire or Geohashes,
  /// this query would also filter by proximity to the Captain's location.
  DispatchFeedProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'dispatchFeedProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$dispatchFeedHash();

  @$internal
  @override
  $StreamProviderElement<List<OrderModel>> $createElement(
          $ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<OrderModel>> create(Ref ref) {
    return dispatchFeed(ref);
  }
}

String _$dispatchFeedHash() => r'cc57e9617fb32a28390da501af68d6139849a75d';
