import '../models/driver.dart';
import '../services/supabase_service.dart';

class DriverRepository {
  final _client = SupabaseService.client;

  Future<Driver?> getDriverByUserId(String userId) async {
    final data = await _client
        .from('drivers')
        .select()
        .eq('user_id', userId)
        .maybeSingle();
    return data != null ? Driver.fromJson(data) : null;
  }

  Future<Driver?> getDriverById(String id) async {
    final data = await _client
        .from('drivers')
        .select()
        .eq('id', id)
        .maybeSingle();
    return data != null ? Driver.fromJson(data) : null;
  }

  Future<Driver> createDriver({
    required String userId,
    required String fullName,
    required String phone,
    required String email,
    required VehicleType vehicleType,
  }) async {
    final data = await _client.from('drivers').insert({
      'user_id': userId,
      'full_name': fullName,
      'phone': phone,
      'email': email,
      'vehicle_type': vehicleType.name,
    }).select().single();
    return Driver.fromJson(data);
  }

  Future<void> updateDriver(String id, Map<String, dynamic> updates) async {
    await _client.from('drivers').update(updates).eq('id', id);
  }

  Future<void> setOnlineStatus(String id, bool isOnline) async {
    await _client.from('drivers').update({
      'is_online': isOnline,
      'last_seen_at': DateTime.now().toIso8601String(),
    }).eq('id', id);
  }

  Future<void> updateFcmToken(String id, String token) async {
    await _client.from('drivers').update({'fcm_token': token}).eq('id', id);
  }

  Stream<Driver> streamDriver(String id) {
    return _client
        .from('drivers')
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((data) => Driver.fromJson(data.first));
  }
}
