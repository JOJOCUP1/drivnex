import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/order.dart';
import '../../../data/repositories/order_repository.dart';
import '../../../providers/order_provider.dart';

class OrderDetailScreen extends ConsumerWidget {
  final String orderId;
  const OrderDetailScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderFuture = ref.watch(_orderDetailProvider(orderId));

    return Scaffold(
      appBar: AppBar(title: const Text('Order Detail')),
      body: orderFuture.when(
        data: (order) => order == null
            ? const Center(child: Text('Order not found'))
            : _OrderDetail(order: order),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

final _orderDetailProvider = FutureProvider.family<Order?, String>((ref, id) {
  return ref.watch(orderRepositoryProvider).getOrderById(id);
});

class _OrderDetail extends ConsumerWidget {
  final Order order;
  const _OrderDetail({required this.order});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Pay card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00D4AA), Color(0xFF00A080)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Text(
                  '€${order.computedTotalPay.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                const SizedBox(height: 4),
                Text(
                  'Base €${order.basePay.toStringAsFixed(2)} + Tip €${order.tip.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Info
          _InfoCard(children: [
            _InfoRow(label: 'Partner', value: _partnerLabel(order.partner)),
            _InfoRow(
                label: 'Service',
                value: order.serviceType.name.replaceAll('_', ' ')),
            if (order.distanceKm != null)
              _InfoRow(
                  label: 'Distance',
                  value: '${order.distanceKm!.toStringAsFixed(1)} km'),
            if (order.estimatedMinutes != null)
              _InfoRow(
                  label: 'Est. time', value: '${order.estimatedMinutes} min'),
          ]),

          const SizedBox(height: 16),

          // Pickup
          _SectionHeader(icon: Icons.circle_rounded, color: AppColors.delivered, title: 'Pickup'),
          _InfoCard(children: [
            _InfoRow(label: 'Address', value: order.pickupAddress),
            if (order.pickupInstructions != null)
              _InfoRow(label: 'Instructions', value: order.pickupInstructions!),
          ]),
          _NavigateButton(lat: order.pickupLat, lng: order.pickupLng),

          const SizedBox(height: 16),

          // Drop-off
          _SectionHeader(
              icon: Icons.location_on_rounded, color: AppColors.cancelled, title: 'Drop-off'),
          _InfoCard(children: [
            _InfoRow(label: 'Address', value: order.dropoffAddress),
            if (order.dropoffInstructions != null)
              _InfoRow(label: 'Instructions', value: order.dropoffInstructions!),
          ]),
          _NavigateButton(lat: order.dropoffLat, lng: order.dropoffLng),

          const SizedBox(height: 24),

          // Action buttons
          if (order.status == OrderStatus.accepted)
            ElevatedButton.icon(
              onPressed: () => _updateStatus(
                  context, ref, order.id, OrderStatus.pickedUp),
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Mark as Picked Up'),
            ),

          if (order.status == OrderStatus.pickedUp ||
              order.status == OrderStatus.inTransit) ...[
            ElevatedButton.icon(
              onPressed: () => _updateStatus(
                  context, ref, order.id, OrderStatus.delivered),
              icon: const Icon(Icons.done_all_rounded),
              label: const Text('Mark as Delivered'),
            ),
            const SizedBox(height: 10),
          ],

          if (order.status == OrderStatus.accepted ||
              order.status == OrderStatus.pickedUp)
            OutlinedButton(
              onPressed: () =>
                  _updateStatus(context, ref, order.id, OrderStatus.cancelled),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 52),
                foregroundColor: AppColors.cancelled,
                side: const BorderSide(color: AppColors.cancelled),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('Cancel Order'),
            ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Future<void> _updateStatus(BuildContext context, WidgetRef ref,
      String orderId, OrderStatus status) async {
    await ref.read(activeOrderNotifierProvider.notifier).updateStatus(orderId, status);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Status updated to ${status.name}'),
        backgroundColor: AppColors.delivered,
      ));
    }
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

class _NavigateButton extends StatelessWidget {
  final double lat, lng;
  const _NavigateButton({required this.lat, required this.lng});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: OutlinedButton.icon(
        onPressed: () async {
          final uri = Uri.parse(
              'google.navigation:q=$lat,$lng&mode=d');
          if (await canLaunchUrl(uri)) launchUrl(uri);
        },
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, 44),
          side: const BorderSide(color: AppColors.accent),
          foregroundColor: AppColors.accent,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
        icon: const Icon(Icons.navigation_rounded, size: 18),
        label: const Text('Navigate'),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  const _SectionHeader(
      {required this.icon, required this.color, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(width: 8),
          Text(title,
              style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5)),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final List<Widget> children;
  const _InfoCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: children
            .expand((w) => [w, const Divider(height: 16)])
            .toList()
          ..removeLast(),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 90,
          child: Text(label,
              style: const TextStyle(
                  color: AppColors.textSecondary, fontSize: 12)),
        ),
        Expanded(
          child: Text(value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        ),
      ],
    );
  }
}
