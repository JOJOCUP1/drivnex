// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$liveOrdersHash() => r'6ca043c9c790b98b3eec50244d765f1e05427370';

/// See also [liveOrders].
@ProviderFor(liveOrders)
final liveOrdersProvider = AutoDisposeStreamProvider<List<Order>>.internal(
  liveOrders,
  name: r'liveOrdersProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$liveOrdersHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef LiveOrdersRef = AutoDisposeStreamProviderRef<List<Order>>;
String _$myActiveOrdersHash() => r'648d1171afadc89863a52983b3ba3187a09d7f0c';

/// See also [myActiveOrders].
@ProviderFor(myActiveOrders)
final myActiveOrdersProvider = AutoDisposeStreamProvider<List<Order>>.internal(
  myActiveOrders,
  name: r'myActiveOrdersProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$myActiveOrdersHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MyActiveOrdersRef = AutoDisposeStreamProviderRef<List<Order>>;
String _$nearbyOrdersHash() => r'996a552f955656f94490868b82be6d65808e446a';

/// See also [NearbyOrders].
@ProviderFor(NearbyOrders)
final nearbyOrdersProvider =
    AutoDisposeAsyncNotifierProvider<NearbyOrders, List<Order>>.internal(
  NearbyOrders.new,
  name: r'nearbyOrdersProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$nearbyOrdersHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$NearbyOrders = AutoDisposeAsyncNotifier<List<Order>>;
String _$orderHistoryHash() => r'b7d0e97c798fa698c6b5bf9b278316f8c9056a78';

/// See also [OrderHistory].
@ProviderFor(OrderHistory)
final orderHistoryProvider =
    AutoDisposeAsyncNotifierProvider<OrderHistory, List<Order>>.internal(
  OrderHistory.new,
  name: r'orderHistoryProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$orderHistoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OrderHistory = AutoDisposeAsyncNotifier<List<Order>>;
String _$activeOrderNotifierHash() =>
    r'a3e3e9993d49f8a259ba3a797bcabacaa6f0df5e';

/// See also [ActiveOrderNotifier].
@ProviderFor(ActiveOrderNotifier)
final activeOrderNotifierProvider =
    AutoDisposeAsyncNotifierProvider<ActiveOrderNotifier, Order?>.internal(
  ActiveOrderNotifier.new,
  name: r'activeOrderNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$activeOrderNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ActiveOrderNotifier = AutoDisposeAsyncNotifier<Order?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
