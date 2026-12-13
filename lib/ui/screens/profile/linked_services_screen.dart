import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/order.dart';
import '../../../data/models/partner_account.dart';
import '../../../providers/driver_provider.dart';

final _partnerAccountsProvider =
    FutureProvider<List<PartnerAccount>>((ref) async {
  final driver = ref.watch(driverNotifierProvider).valueOrNull;
  if (driver == null) return [];
  final data = await Supabase.instance.client
      .from('partner_accounts')
      .select()
      .eq('driver_id', driver.id);
  return (data as List).map((e) => PartnerAccount.fromJson(e)).toList();
});

class LinkedServicesScreen extends ConsumerWidget {
  const LinkedServicesScreen({super.key});

  // All supported partners
  static const _allPartners = [
    PartnerName.glovo,
    PartnerName.boltCourier,
    PartnerName.boltTaxi,
    PartnerName.wolt,
    PartnerName.uber,
    PartnerName.instabox,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsAsync = ref.watch(_partnerAccountsProvider);
    final driver = ref.watch(driverNotifierProvider).valueOrNull;

    return Scaffold(
      appBar: AppBar(title: const Text('Linked Services')),
      body: accountsAsync.when(
        data: (accounts) {
          final linkedPartners = {for (final a in accounts) a.partner: a};

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Connect your courier & taxi accounts to receive orders from all platforms in one place.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              ..._allPartners.map((partner) {
                final account = linkedPartners[partner];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _PartnerTile(
                    partner: partner,
                    account: account,
                    driverId: driver?.id,
                    onRefresh: () => ref.refresh(_partnerAccountsProvider),
                  ),
                );
              }),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _PartnerTile extends StatelessWidget {
  final PartnerName partner;
  final PartnerAccount? account;
  final String? driverId;
  final VoidCallback onRefresh;

  const _PartnerTile({
    required this.partner,
    required this.account,
    required this.driverId,
    required this.onRefresh,
  });

  bool get _isLinked => account != null && account!.isActive && !account!.isExpired;

  @override
  Widget build(BuildContext context) {
    final (label, color, icon) = _partnerInfo();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _isLinked ? color.withValues(alpha: 0.4) : AppColors.divider,
          width: _isLinked ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(
                  _isLinked ? 'Connected' : 'Not connected',
                  style: TextStyle(
                    color: _isLinked ? AppColors.delivered : AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          _isLinked
              ? OutlinedButton(
                  onPressed: () => _disconnect(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.cancelled,
                    side: const BorderSide(color: AppColors.cancelled),
                    minimumSize: const Size(90, 36),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Disconnect'),
                )
              : ElevatedButton(
                  onPressed: driverId != null ? () => _connect(context) : null,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(90, 36),
                    backgroundColor: color,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    textStyle: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  child: const Text('Connect'),
                ),
        ],
      ),
    );
  }

  Future<void> _connect(BuildContext context) async {
    // Launch OAuth URL for partner
    final supabaseUrl = Supabase.instance.client.rest.url;
    final oauthUrl =
        '$supabaseUrl/functions/v1/oauth-callback?partner=${partner.name}&state=$driverId';
    final uri = Uri.parse(oauthUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
    onRefresh();
  }

  Future<void> _disconnect(BuildContext context) async {
    if (account == null) return;
    await Supabase.instance.client
        .from('partner_accounts')
        .update({'is_active': false}).eq('id', account!.id);
    onRefresh();
  }

  (String, Color, IconData) _partnerInfo() {
    return switch (partner) {
      PartnerName.glovo => ('Glovo', AppColors.glovo, Icons.delivery_dining_rounded),
      PartnerName.boltCourier => ('Bolt Courier', AppColors.bolt, Icons.electric_scooter_rounded),
      PartnerName.boltTaxi => ('Bolt Taxi', AppColors.bolt, Icons.local_taxi_rounded),
      PartnerName.wolt => ('Wolt', AppColors.wolt, Icons.lunch_dining_rounded),
      PartnerName.uber => ('Uber', Colors.white, Icons.directions_car_rounded),
      PartnerName.instabox => ('Instabox', AppColors.accentLight, Icons.inventory_2_rounded),
    };
  }
}
