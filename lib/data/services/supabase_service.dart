import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static final _client = Supabase.instance.client;

  static SupabaseClient get client => _client;

  // Auth
  static Session? get currentSession => _client.auth.currentSession;
  static User? get currentUser => _client.auth.currentUser;
  static bool get isLoggedIn => currentUser != null;

  // Sign in with Google
  static Future<void> signInWithGoogle() async {
    await _client.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: 'drivnex://auth-callback',
    );
  }

  // Sign in with email/password
  static Future<AuthResponse> signInWithEmail(
      String email, String password) async {
    return _client.auth.signInWithPassword(email: email, password: password);
  }

  // Sign up
  static Future<AuthResponse> signUpWithEmail(
      String email, String password) async {
    return _client.auth.signUp(email: email, password: password);
  }

  // Sign out
  static Future<void> signOut() async {
    await _client.auth.signOut();
  }

  // Realtime: subscribe to new pending orders
  static RealtimeChannel subscribeToOrders({
    required void Function(Map<String, dynamic> record) onInsert,
    required void Function(Map<String, dynamic> record) onUpdate,
  }) {
    return _client
        .channel('public:orders')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'orders',
          callback: (payload) => onInsert(payload.newRecord),
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'orders',
          callback: (payload) => onUpdate(payload.newRecord),
        )
        .subscribe();
  }

  // Realtime: driver location updates
  static RealtimeChannel subscribeToDrivers({
    required void Function(Map<String, dynamic> record) onChange,
  }) {
    return _client
        .channel('public:drivers')
        .onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'drivers',
          callback: (payload) => onChange(payload.newRecord),
        )
        .subscribe();
  }
}
