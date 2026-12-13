import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/earnings.dart';
import '../../../data/models/order.dart';
import '../../../providers/driver_provider.dart';

final _earningsProvider = FutureProvider<List<Earning>>((ref) async {
  final driver = ref.watch(driverNotifierProvider).valueOrNull;
  if (driver == null) return [];
  final data = await Supabase.instance.client
      .from('earnings')
      .select()
      .eq('driver_id', driver.id)
      .order('created_at', ascending: false)
      .limit(100);
  return (data as List).map((e) => Earning.fromJson(e)).toList();
});

class EarningsScreen extends ConsumerWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final earningsAsync = ref.watch(_earningsProvider);
    final driver = ref.watch(driverNotifierProvider).valueOrNull;

    return Scaffold(
      appBar: AppBar(title: const Text('Earnings')),
      body: earningsAsync.when(
        data: (earnings) {
          final total = earnings.fold(0.0, (sum, e) => sum + e.amount);
          final pending = earnings
              .where((e) => e.payoutStatus == PayoutStatus.pending)
              .fold(0.0, (sum, e) => sum + e.amount);
          final thisWeek = _thisWeekEarnings(earnings);

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Summary cards
                      Row(children: [
                        Expanded(
                            child: _SummaryCard(
                                label: 'Total Earned',
                                value: '€${total.toStringAsFixed(2)}',
                                color: AppColors.accent)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: _SummaryCard(
                                label: 'Pending Payout',
                                value: '€${pending.toStringAsFixed(2)}',
                                color: AppColors.pending)),
                      ]),
                      const SizedBox(height: 12),
                      Row(children: [
                        Expanded(
                            child: _SummaryCard(
                                label: 'This Week',
                                value: '€${thisWeek.toStringAsFixed(2)}',
                                color: AppColors.inTransit)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: _SummaryCard(
                                label: 'Deliveries',
                                value:
                                    '${driver?.totalDeliveries ?? 0}',
                                color: AppColors.delivered)),
                      ]),
                      const SizedBox(height: 20),

                      // Payout button
                      if (pending > 0)
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.account_balance_wallet_rounded),
                          label: Text(
                              'Request Payout (€${pending.toStringAsFixed(2)})'),
                        ),

                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Transaction History',
                            style: Theme.of(context).textTheme.titleMedium),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),

              // Earnings list
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) => Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: _EarningTile(earning: earnings[i]),
                  ),
                  childCount: earnings.length,
                ),
              ),

              if (earnings.isEmpty)
                const SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.account_balance_wallet_outlined,
                            size: 48, color: AppColors.textSecondary),
                        SizedBox(height: 12),
                        Text('No earnings yet',
                            style: TextStyle(color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                ),

              const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  double _thisWeekEarnings(List<Earning> earnings) {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final start = DateTime(weekStart.year, weekStart.month, weekStart.day);
    return earnings
        .where((e) => e.createdAt != null && e.createdAt!.isAfter(start))
        .fold(0.0, (sum, e) => sum + e.amount);
  }
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _SummaryCard(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value,
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(label,
              style: const TextStyle(
                  fontSize: 11, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _EarningTile extends StatelessWidget {
  final Earning earning;
  const _EarningTile({required this.earning});

  @override
  Widget build(BuildContext context) {
    final isDelivery = earning.type == 'delivery';
    final isTip = earning.type == 'tip';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: (isDelivery
                      ? AppColors.accent
                      : isTip
                          ? AppColors.delivered
                          : AppColors.pending)
                  .withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              isDelivery
                  ? Icons.local_shipping_rounded
                  : isTip
                      ? Icons.volunteer_activism_rounded
                      : Icons.card_giftcard_rounded,
              size: 20,
              color: isDelivery
                  ? AppColors.accent
                  : isTip
                      ? AppColors.delivered
                      : AppColors.pending,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  earning.type[0].toUpperCase() + earning.type.substring(1),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                if (earning.partner != null)
                  Text(
                    _partnerLabel(earning.partner!),
                    style: const TextStyle(
                        color: AppColors.textSecondary, fontSize: 12),
                  ),
                if (earning.createdAt != null)
                  Text(
                    DateFormat('MMM d, HH:mm').format(earning.createdAt!),
                    style: const TextStyle(
                        color: AppColors.textSecondary, fontSize: 11),
                  ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '€${earning.amount.toStringAsFixed(2)}',
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent),
              ),
              _PayoutBadge(status: earning.payoutStatus),
            ],
          ),
        ],
      ),
    );
  }

  String _partnerLabel(PartnerName p) {
    return switch (p) {
      PartnerName.glovo => 'Glovo',
      PartnerName.boltCourier => 'Bolt Courier',
      PartnerName.boltTaxi => 'Bolt Taxi',
      PartnerName.wolt => 'Wolt',
      PartnerName.uber => 'Uber',
      PartnerName.instabox => 'Instabox',
    };
  }
}

class _PayoutBadge extends StatelessWidget {
  final PayoutStatus status;
  const _PayoutBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      PayoutStatus.pending => ('Pending', AppColors.pending),
      PayoutStatus.processing => ('Processing', AppColors.inTransit),
      PayoutStatus.completed => ('Paid', AppColors.delivered),
      PayoutStatus.failed => ('Failed', AppColors.cancelled),
    };

    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(label,
          style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w600)),
    );
  }
}
