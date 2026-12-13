import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Handle background messages
}

class NotificationService {
  static final _messaging = FirebaseMessaging.instance;
  static final _local = FlutterLocalNotificationsPlugin();

  static const _androidChannel = AndroidNotificationChannel(
    'orders_channel',
    'Orders',
    description: 'New order notifications',
    importance: Importance.max,
    playSound: true,
    enableVibration: true,
  );

  static Future<void> initialize(String driverId) async {
    // Register background handler
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Request permissions
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      criticalAlert: true,
    );

    // Init local notifications
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    await _local.initialize(
      const InitializationSettings(
          android: androidSettings, iOS: iosSettings),
      onDidReceiveNotificationResponse: (response) {
        _handleNotificationTap(response.payload);
      },
    );

    // Create Android channel
    await _local
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_androidChannel);

    // Save FCM token
    final token = await _messaging.getToken();
    if (token != null) {
      await _saveFcmToken(driverId, token);
    }

    // Token refresh
    _messaging.onTokenRefresh.listen((token) => _saveFcmToken(driverId, token));

    // Foreground messages
    FirebaseMessaging.onMessage.listen(_showLocalNotification);

    // Background tap
    FirebaseMessaging.onMessageOpenedApp
        .listen((msg) => _handleNotificationTap(msg.data['order_id']));
  }

  static Future<void> _saveFcmToken(String driverId, String token) async {
    await Supabase.instance.client
        .from('drivers')
        .update({'fcm_token': token}).eq('id', driverId);
  }

  static Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;

    await _local.show(
      message.hashCode,
      notification.title ?? 'New Order',
      notification.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _androidChannel.id,
          _androidChannel.name,
          channelDescription: _androidChannel.description,
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentSound: true,
          presentBadge: true,
        ),
      ),
      payload: message.data['order_id'],
    );
  }

  static void _handleNotificationTap(String? orderId) {
    if (orderId == null) return;
    // Navigation handled by GoRouter via deep link
  }

  static Future<void> dispose() async {
    await _messaging.deleteToken();
  }
}
