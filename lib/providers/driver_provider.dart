import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/models/driver.dart';
import '../data/repositories/driver_repository.dart';
import 'auth_provider.dart';

part 'driver_provider.g.dart';

final driverRepositoryProvider =
    Provider<DriverRepository>((ref) => DriverRepository());

@riverpod
class DriverNotifier extends _$DriverNotifier {
  @override
  Future<Driver?> build() async {
    final user = ref.watch(authStateProvider).valueOrNull?.session?.user;
    if (user == null) return null;
    final repo = ref.read(driverRepositoryProvider);
    return repo.getDriverByUserId(user.id);
  }

  Future<void> toggleOnline(bool isOnline) async {
    final driver = state.valueOrNull;
    if (driver == null) return;
    await ref.read(driverRepositoryProvider).setOnlineStatus(driver.id, isOnline);
    state = AsyncData(driver.copyWith(isOnline: isOnline));
  }

  Future<void> refresh() async {
    final user = ref.read(authStateProvider).valueOrNull?.session?.user;
    if (user == null) return;
    final repo = ref.read(driverRepositoryProvider);
    final driver = await repo.getDriverByUserId(user.id);
    state = AsyncData(driver);
  }
}

@riverpod
Stream<Driver> driverStream(DriverStreamRef ref, String driverId) {
  return ref.watch(driverRepositoryProvider).streamDriver(driverId);
}
