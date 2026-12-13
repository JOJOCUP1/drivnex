import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../data/models/order.dart';
import '../../../../providers/order_provider.dart';

class OrderCard extends ConsumerWidget {
  final Order order;
  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => context.push('/orders/${order.id}'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.divider, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              children: [
                _PartnerBadge(partner: order.partner),
                const SizedBox(width: 8),
                if (order.isMultiDrop)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.inTransit.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Multi-drop',
                        style: TextStyle(
                            color: AppColors.inTransit,
                            fontSize: 10,
                            fontWeight: FontWeight.w600)),
                  ),
                const Spacer(),
                Text(
                  '€${order.computedTotalPay.toStringAsFixed(2)}',
                  style: const TextStyle(
                      color: AppColors.accent,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),

            // Pickup
            _AddressRow(
              icon: Icons.circle_rounded,
              iconColor: AppColors.delivered,
              label: 'Pickup',
              address: order.pickupAddress,
            ),
            const SizedBox(height: 8),

            // Dashed connector
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Column(
                children: List.generate(
                    3,
                    (i) => Container(
                        width: 2,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 3),
                        color: AppColors.divider)),
              ),
            ),
            const SizedBox(height: 4),

            // Dropoff
            _AddressRow(
              icon: Icons.location_on_rounded,
              iconColor: AppColors.cancelled,
              label: 'Drop-off',
              address: order.dropoffAddress,
            ),

            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),

            // Stats row
            Row(
              children: [
                if (order.distanceKm != null)
                  _StatChip(
                      icon: Icons.route_rounded,
                      text: '${order.distanceKm!.toStringAsFixed(1)} km'),
                if (order.estimatedMinutes != null) ...[
                  const SizedBox(width: 8),
                  _StatChip(
                      icon: Icons.timer_outlined,
                      text: '${order.estimatedMinutes} min'),
                ],
                const Spacer(),
                // Accept button
                ElevatedButton(
                  onPressed: () async {
                    await ref
                        .read(nearbyOrdersProvider.notifier)
                        .acceptOrder(order.id);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text('Order accepted!'),
                        backgroundColor: AppColors.delivered,
                      ));
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(100, 38),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    textStyle: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  child: const Text('Accept'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PartnerBadge extends StatelessWidget {
  final PartnerName partner;
  const _PartnerBadge({required this.partner});

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (partner) {
      PartnerName.glovo => ('Glovo', AppColors.glovo),
      PartnerName.boltCourier => ('Bolt', AppColors.bolt),
      PartnerName.boltTaxi => ('Bolt Taxi', AppColors.bolt),
      PartnerName.wolt => ('Wolt', AppColors.wolt),
      PartnerName.uber => ('Uber', Colors.white),
      PartnerName.instabox => ('Instabox', AppColors.accentLight),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label,
          style: TextStyle(
              color: color, fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }
}

class _AddressRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String address;

  const _AddressRow({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: iconColor, size: 14),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w500)),
              Text(address,
                  style: const TextStyle(fontSize: 13),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _StatChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Text(text,
            style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w500)),
      ],
    );
  }
}
