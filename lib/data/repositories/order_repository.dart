import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/order.dart';
import '../services/supabase_service.dart';

class OrderRepository {
  final _client = SupabaseService.client;

  Future<List<Order>> getNearbyOrders({
    required double lat,
    required double lng,
    double radiusKm = 5.0,
  }) async {
    final data = await _client.rpc(
      'get_nearby_orders',
      params: {
        'driver_lat': lat,
        'driver_lng': lng,
        'radius_km': radiusKm,
      },
    );
    return (data as List).map((e) => Order.fromJson(e)).toList();
  }

  Future<Order?> getOrderById(String id) async {
    final data = await _client
        .from('orders')
        .select()
        .eq('id', id)
        .maybeSingle();
    return data != null ? Order.fromJson(data) : null;
  }

  Future<List<Order>> getMyOrders(String driverId,
      {List<OrderStatus>? statuses}) async {
    var query = _client.from('orders').select().eq('driver_id', driverId);
    if (statuses != null && statuses.isNotEmpty) {
      query = query.inFilter(
          'status', statuses.map((s) => s.name).toList());
    }
    final data = await query.order('created_at', ascending: false).limit(50);
    return (data as List).map((e) => Order.fromJson(e)).toList();
  }

  Future<void> acceptOrder(String orderId, String driverId) async {
    await _client
        .from('orders')
        .update({
          'driver_id': driverId,
          'status': 'accepted',
          'accepted_at': DateTime.now().toIso8601String(),
        })
        .eq('id', orderId)
        .eq('status', 'pending'); // optimistic lock
  }

  Future<void> updateOrderStatus(String orderId, OrderStatus status) async {
    final update = <String, dynamic>{'status': status.name};
    if (status == OrderStatus.pickedUp) {
      update['picked_up_at'] = DateTime.now().toIso8601String();
    }
    if (status == OrderStatus.delivered) {
      update['delivered_at'] = DateTime.now().toIso8601String();
    }
    if (status == OrderStatus.cancelled) {
      update['cancelled_at'] = DateTime.now().toIso8601String();
    }
    await _client.from('orders').update(update).eq('id', orderId);
  }

  Stream<List<Order>> streamPendingOrders() {
    return _client
        .from('orders')
        .stream(primaryKey: ['id'])
        .eq('status', 'pending')
        .order('created_at')
        .limit(20)
        .map((data) => data.map(Order.fromJson).toList());
  }

  Stream<List<Order>> streamMyActiveOrders(String driverId) {
    return _client
        .from('orders')
        .stream(primaryKey: ['id'])
        .eq('driver_id', driverId)
        .inFilter('status', ['accepted', 'picked_up', 'in_transit'])
        .order('created_at')
        .map((data) => data.map(Order.fromJson).toList());
  }
}
