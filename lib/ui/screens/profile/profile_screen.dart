import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/constants/app_colors.dart';
import '../../../providers/driver_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../data/models/driver.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final driverAsync = ref.watch(driverNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () async {
              await ref.read(authNotifierProvider.notifier).signOut();
              if (context.mounted) context.go('/login');
            },
          ),
        ],
      ),
      body: driverAsync.when(
        data: (driver) => driver == null
            ? const Center(child: Text('No driver profile found'))
            : _ProfileContent(driver: driver),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  final Driver driver;
  const _ProfileContent({required this.driver});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Avatar
          CircleAvatar(
            radius: 48,
            backgroundColor: AppColors.surfaceLight,
            backgroundImage: driver.avatarUrl != null
                ? CachedNetworkImageProvider(driver.avatarUrl!)
                : null,
            child: driver.avatarUrl == null
                ? Text(
                    driver.fullName.isNotEmpty
                        ? driver.fullName[0].toUpperCase()
                        : '?',
                    style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.accent),
                  )
                : null,
          ),
          const SizedBox(height: 16),
          Text(driver.fullName,
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(driver.email,
              style: const TextStyle(color: AppColors.textSecondary)),

          const SizedBox(height: 8),

          // Verification badge
          if (driver.isVerified)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.delivered.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.verified_rounded,
                      color: AppColors.delivered, size: 14),
                  SizedBox(width: 4),
                  Text('Verified',
                      style: TextStyle(
                          color: AppColors.delivered,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ),

          const SizedBox(height: 24),

          // Stats
          Row(children: [
            _StatTile(
                value: driver.totalDeliveries.toString(),
                label: 'Deliveries'),
            _StatTile(
                value: driver.rating.toStringAsFixed(1),
                label: 'Rating'),
            _StatTile(
                value: '€${driver.totalEarnings.toStringAsFixed(0)}',
                label: 'Total Earned'),
          ]),

          const SizedBox(height: 20),

          // Info card
          _InfoCard(children: [
            _InfoRow(
                icon: Icons.phone_rounded, label: 'Phone', value: driver.phone),
            _InfoRow(
                icon: Icons.directions_bike_rounded,
                label: 'Vehicle',
                value: _vehicleLabel(driver.vehicleType)),
            if (driver.vehiclePlate != null)
              _InfoRow(
                  icon: Icons.credit_card_rounded,
                  label: 'Plate',
                  value: driver.vehiclePlate!),
          ]),

          const SizedBox(height: 16),

          // Menu items
          _MenuTile(
            icon: Icons.link_rounded,
            label: 'Linked Services',
            onTap: () => context.push('/profile/linked-services'),
          ),
          const SizedBox(height: 8),
          _MenuTile(
            icon: Icons.account_balance_rounded,
            label: 'Stripe Payout Setup',
            onTap: () {},
          ),
          const SizedBox(height: 8),
          _MenuTile(
            icon: Icons.notifications_outlined,
            label: 'Notification Settings',
            onTap: () {},
          ),
          const SizedBox(height: 8),
          _MenuTile(
            icon: Icons.help_outline_rounded,
            label: 'Help & Support',
            onTap: () {},
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  String _vehicleLabel(VehicleType t) {
    return switch (t) {
      VehicleType.bicycle => 'Bicycle',
      VehicleType.scooter => 'Scooter',
      VehicleType.car => 'Car',
      VehicleType.van => 'Van',
    };
  }
}

class _StatTile extends StatelessWidget {
  final String value;
  final String label;
  const _StatTile({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.divider),
        ),
        child: Column(children: [
          Text(value,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.accent)),
          const SizedBox(height: 4),
          Text(label,
              style: const TextStyle(
                  fontSize: 11, color: AppColors.textSecondary)),
        ]),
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
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.textSecondary),
        const SizedBox(width: 12),
        Text(label,
            style:
                const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
        const Spacer(),
        Text(value,
            style:
                const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
      ],
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _MenuTile(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppColors.textSecondary),
            const SizedBox(width: 14),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
            const Spacer(),
            const Icon(Icons.chevron_right_rounded,
                color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
