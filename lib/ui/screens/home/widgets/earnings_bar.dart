import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../providers/driver_provider.dart';

class EarningsBar extends ConsumerWidget {
  const EarningsBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final driver = ref.watch(driverNotifierProvider).valueOrNull;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          _EarningStat(
            label: "Today",
            value: _getTodayEarnings(driver?.id),
          ),
          _Divider(),
          _EarningStat(
            label: "Rating",
            value: '${driver?.rating.toStringAsFixed(1) ?? '–'} ⭐',
          ),
          _Divider(),
          _EarningStat(
            label: "Deliveries",
            value: '${driver?.totalDeliveries ?? 0}',
          ),
        ],
      ),
    );
  }

  // In a real app, this would come from a provider querying today's earnings
  String _getTodayEarnings(String? driverId) {
    return '€0.00';
  }
}

class _EarningStat extends StatelessWidget {
  final String label;
  final String value;
  const _EarningStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(
                  fontSize: 11, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 32, color: AppColors.divider);
  }
}
