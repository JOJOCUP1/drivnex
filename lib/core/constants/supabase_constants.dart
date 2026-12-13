class SupabaseConstants {
  SupabaseConstants._();

  // Tables
  static const driversTable = 'drivers';
  static const ordersTable = 'orders';
  static const earningsTable = 'earnings';
  static const partnerAccountsTable = 'partner_accounts';
  static const locationHistoryTable = 'location_history';
  static const webhookEventsTable = 'webhook_events';

  // RPC Functions
  static const getNearbyOrders = 'get_nearby_orders';
  static const updateDriverLocation = 'update_driver_location';

  // Realtime Channels
  static const ordersChannel = 'public:orders';
  static const driversChannel = 'public:drivers';

  // Edge Functions
  static const partnerWebhookFn = 'partner-webhook';
  static const buildBatchFn = 'build-batch';
  static const oauthCallbackFn = 'oauth-callback';
  static const notifyDriverFn = 'notify-driver';
  static const stripeOnboardFn = 'stripe-onboard';
  static const processPayoutsFn = 'process-payouts';

  // Storage Buckets
  static const avatarsBucket = 'avatars';
  static const documentsBucket = 'documents';
}
