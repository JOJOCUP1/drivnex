// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$driverStreamHash() => r'4a206e27a9c7b9e4e2e5deb7b4bec4bff432c55a';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [driverStream].
@ProviderFor(driverStream)
const driverStreamProvider = DriverStreamFamily();

/// See also [driverStream].
class DriverStreamFamily extends Family<AsyncValue<Driver>> {
  /// See also [driverStream].
  const DriverStreamFamily();

  /// See also [driverStream].
  DriverStreamProvider call(
    String driverId,
  ) {
    return DriverStreamProvider(
      driverId,
    );
  }

  @override
  DriverStreamProvider getProviderOverride(
    covariant DriverStreamProvider provider,
  ) {
    return call(
      provider.driverId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'driverStreamProvider';
}

/// See also [driverStream].
class DriverStreamProvider extends AutoDisposeStreamProvider<Driver> {
  /// See also [driverStream].
  DriverStreamProvider(
    String driverId,
  ) : this._internal(
          (ref) => driverStream(
            ref as DriverStreamRef,
            driverId,
          ),
          from: driverStreamProvider,
          name: r'driverStreamProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$driverStreamHash,
          dependencies: DriverStreamFamily._dependencies,
          allTransitiveDependencies:
              DriverStreamFamily._allTransitiveDependencies,
          driverId: driverId,
        );

  DriverStreamProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.driverId,
  }) : super.internal();

  final String driverId;

  @override
  Override overrideWith(
    Stream<Driver> Function(DriverStreamRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DriverStreamProvider._internal(
        (ref) => create(ref as DriverStreamRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        driverId: driverId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<Driver> createElement() {
    return _DriverStreamProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DriverStreamProvider && other.driverId == driverId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, driverId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin DriverStreamRef on AutoDisposeStreamProviderRef<Driver> {
  /// The parameter `driverId` of this provider.
  String get driverId;
}

class _DriverStreamProviderElement
    extends AutoDisposeStreamProviderElement<Driver> with DriverStreamRef {
  _DriverStreamProviderElement(super.provider);

  @override
  String get driverId => (origin as DriverStreamProvider).driverId;
}

String _$driverNotifierHash() => r'17586e72cf4bea911d1cf2042ef9da200e28db83';

/// See also [DriverNotifier].
@ProviderFor(DriverNotifier)
final driverNotifierProvider =
    AutoDisposeAsyncNotifierProvider<DriverNotifier, Driver?>.internal(
  DriverNotifier.new,
  name: r'driverNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$driverNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$DriverNotifier = AutoDisposeAsyncNotifier<Driver?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
