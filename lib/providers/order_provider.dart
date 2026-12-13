import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/models/order.dart';
import '../data/repositories/order_repository.dart';
import 'driver_provider.dart';
import 'location_provider.dart';

part 'order_provider.g.dart';

final orderRepositoryProvider =
    Provider<OrderRepository>((ref) => OrderRepository());

@riverpod
class NearbyOrders extends _$NearbyOrders {
  @override
  Future<List<Order>> build() async {
    return _fetchNearbyOrders();
  }

  Future<List<Order>> _fetchNearbyOrders() async {
    final location = ref.read(locationProvider);
    if (location == null) return [];
    return ref.read(orderRepositoryProvider).getNearbyOrders(
          lat: location.latitude,
          lng: location.longitude,
        );
  }

  Future<void> acceptOrder(String orderId) async {
    final driver = ref.read(driverNotifierProvider).valueOrNull;
    if (driver == null) return;
    await ref.read(orderRepositoryProvider).acceptOrder(orderId, driver.id);
    ref.invalidateSelf();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetchNearbyOrders);
  }
}

@riverpod
Stream<List<Order>> liveOrders(LiveOrdersRef ref) {
  return ref.watch(orderRepositoryProvider).streamPendingOrders();
}

@riverpod
Stream<List<Order>> myActiveOrders(MyActiveOrdersRef ref) {
  final driver = ref.watch(driverNotifierProvider).valueOrNull;
  if (driver == null) return const Stream.empty();
  return ref.watch(orderRepositoryProvider).streamMyActiveOrders(driver.id);
}

@riverpod
class OrderHistory extends _$OrderHistory {
  @override
  Future<List<Order>> build() async {
    final driver = ref.watch(driverNotifierProvider).valueOrNull;
    if (driver == null) return [];
    return ref.read(orderRepositoryProvider).getMyOrders(
      driver.id,
      statuses: [OrderStatus.delivered, OrderStatus.cancelled],
    );
  }
}

@riverpod
class ActiveOrderNotifier extends _$ActiveOrderNotifier {
  @override
  Future<Order?> build() async {
    final driver = ref.watch(driverNotifierProvider).valueOrNull;
    if (driver == null) return null;
    final orders = await ref.read(orderRepositoryProvider).getMyOrders(
      driver.id,
      statuses: [OrderStatus.accepted, OrderStatus.pickedUp, OrderStatus.inTransit],
    );
    return orders.isNotEmpty ? orders.first : null;
  }

  Future<void> updateStatus(String orderId, OrderStatus status) async {
    await ref.read(orderRepositoryProvider).updateOrderStatus(orderId, status);
    ref.invalidateSelf();
  }
}
