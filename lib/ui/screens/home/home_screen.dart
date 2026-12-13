import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../providers/driver_provider.dart';
import '../../../providers/order_provider.dart';
import '../../../providers/location_provider.dart';
import '../../../data/services/location_service.dart';
import '../../../data/services/notification_service.dart';
import 'widgets/map_view.dart';
import 'widgets/order_card.dart';
import 'widgets/earnings_bar.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool _mapExpanded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _init());
  }

  Future<void> _init() async {
    await ref.read(locationProvider.notifier).fetchCurrentLocation();
    final driver = ref.read(driverNotifierProvider).valueOrNull;
    if (driver != null) {
      await NotificationService.initialize(driver.id);
    }
  }

  Future<void> _toggleOnlineStatus(bool isOnline) async {
    final driver = ref.read(driverNotifierProvider).valueOrNull;
    if (driver == null) return;

    await ref.read(driverNotifierProvider.notifier).toggleOnline(isOnline);

    if (isOnline) {
      await LocationService.startTracking(driver.id);
    } else {
      LocationService.stopTracking();
    }
  }

  @override
  Widget build(BuildContext context) {
    final driverAsync = ref.watch(driverNotifierProvider);
    final liveOrders = ref.watch(liveOrdersProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  driverAsync.when(
                    data: (driver) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          driver != null
                              ? 'Hi, ${driver.fullName.split(' ').first} 👋'
                              : 'Welcome',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Row(children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: driver?.isOnline == true
                                  ? AppColors.delivered
                                  : AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            driver?.isOnline == true
                                ? AppStrings.youAreOnline
                                : AppStrings.youAreOffline,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontSize: 12),
                          ),
                        ]),
                      ],
                    ),
                    loading: () => const SizedBox(
                        width: 120, child: LinearProgressIndicator()),
                    error: (_, __) => const Text('Error loading driver'),
                  ),
                  const Spacer(),
                  // Online toggle
                  driverAsync.when(
                    data: (driver) => Switch.adaptive(
                      value: driver?.isOnline ?? false,
                      onChanged: _toggleOnlineStatus,
                      activeThumbColor: AppColors.accent,
                    ),
                    loading: () => const SizedBox(),
                    error: (_, __) => const SizedBox(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Earnings bar
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: EarningsBar(),
            ),

            const SizedBox(height: 12),

            // Map
            GestureDetector(
              onTap: () => setState(() => _mapExpanded = !_mapExpanded),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: _mapExpanded ? 300 : 180,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const DrivnexMapView(),
              ),
            ),

            const SizedBox(height: 16),

            // Orders list header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(AppStrings.nearbyOrders,
                      style: Theme.of(context).textTheme.titleMedium),
                  const Spacer(),
                  liveOrders.when(
                    data: (orders) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${orders.length} available',
                        style: const TextStyle(
                            color: AppColors.accent,
                            fontSize: 12,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    loading: () => const SizedBox(),
                    error: (_, __) => const SizedBox(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Orders list
            Expanded(
              child: liveOrders.when(
                data: (orders) => orders.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.inbox_rounded,
                                color: AppColors.textSecondary, size: 48),
                            const SizedBox(height: 12),
                            Text(AppStrings.noOrdersNearby,
                                style: Theme.of(context).textTheme.bodyMedium),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: () =>
                            ref.read(nearbyOrdersProvider.notifier).refresh(),
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: orders.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (_, i) => OrderCard(order: orders[i]),
                        ),
                      ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) =>
                    Center(child: Text('Error: $e')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
