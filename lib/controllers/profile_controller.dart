import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/storage/secure_storage_provider.dart';
import '../models/driver_model.dart';
import '../models/vehicle_model.dart';
import '../models/kyc_model.dart';

final profileProvider = NotifierProvider<ProfileNotifier, ProfileState>(
  ProfileNotifier.new,
);

class ProfileState {
  final DriverProfile? profile;
  final List<Vehicle> vehicles;
  final KycStatus kycStatus;

  ProfileState({this.profile, List<Vehicle>? vehicles, KycStatus? kycStatus})
    : vehicles = vehicles ?? [],
      kycStatus = kycStatus ?? KycStatus.pending;

  ProfileState copyWith({
    DriverProfile? profile,
    List<Vehicle>? vehicles,
    KycStatus? kycStatus,
  }) {
    return ProfileState(
      profile: profile ?? this.profile,
      vehicles: vehicles ?? this.vehicles,
      kycStatus: kycStatus ?? this.kycStatus,
    );
  }
}

class ProfileNotifier extends Notifier<ProfileState> {
  dynamic _storage;

  @override
  ProfileState build() {
    _storage = ref.watch(secureStorageProvider);
    _loadFromStorage();
    return ProfileState();
  }

  Future<void> _loadFromStorage() async {
    try {
      final profileJson = await _storage.read(key: 'driver_profile');
      final vehiclesJson = await _storage.read(key: 'vehicles');
      final kyc = await _storage.read(key: 'kyc_status');

      DriverProfile? profile;
      if (profileJson != null) {
        profile = DriverProfile.fromJson(
          jsonDecode(profileJson) as Map<String, dynamic>,
        );
      }

      List<Vehicle> vehicles = [];
      if (vehiclesJson != null) {
        final list = jsonDecode(vehiclesJson) as List<dynamic>;
        vehicles = list
            .map((e) => Vehicle.fromJson(e as Map<String, dynamic>))
            .toList();
      }

      final kycStatus = kyc != null
          ? KycStatusExt.fromString(kyc)
          : KycStatus.pending;

      state = ProfileState(
        profile: profile,
        vehicles: vehicles,
        kycStatus: kycStatus,
      );
    } catch (e) {
      // ignore
    }
  }

  Future<void> saveProfile(DriverProfile profile) async {
    await _storage.write(
      key: 'driver_profile',
      value: jsonEncode(profile.toJson()),
    );
    state = state.copyWith(profile: profile);
  }

  Future<void> setKycStatus(KycStatus status) async {
    await _storage.write(
      key: 'kyc_status',
      value: status.toString().split('.').last,
    );
    state = state.copyWith(kycStatus: status);
  }

  Future<void> addVehicle(Vehicle v) async {
    final newList = List<Vehicle>.from(state.vehicles)..add(v);
    await _storage.write(
      key: 'vehicles',
      value: jsonEncode(newList.map((e) => e.toJson()).toList()),
    );
    state = state.copyWith(vehicles: newList);
  }

  Future<void> removeVehicleAt(int index) async {
    final newList = List<Vehicle>.from(state.vehicles)..removeAt(index);
    await _storage.write(
      key: 'vehicles',
      value: jsonEncode(newList.map((e) => e.toJson()).toList()),
    );
    state = state.copyWith(vehicles: newList);
  }
}
