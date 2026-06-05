// ignore_for_file: unused_import, unused_local_variable
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/services/location_service.dart';
import '../core/services/socket_service.dart';
import '../core/services/background_location_service.dart';
import '../core/network/api_endpoints.dart';
import '../core/network/dio_client.dart';
import '../core/network/api_exception.dart';

enum DriverStatus { offline, online, busy, onTrip, suspended }

final dutyProvider = NotifierProvider<DutyNotifier, DriverStatus>(
  DutyNotifier.new,
);

class DutyNotifier extends Notifier<DriverStatus> {
  late LocationService _locationService;
  late SocketService _socketService;

  @override
  DriverStatus build() {
    _locationService = ref.watch(locationServiceProvider);
    _socketService = ref.watch(socketServiceProvider);
    return DriverStatus.offline;
  }

  Future<void> toggleDuty() async {
    final goingOnline = state == DriverStatus.offline;

    try {
      if (goingOnline) {
        final hasPermission = await _locationService.requestPermission();
        if (!hasPermission) return;

        state = DriverStatus.online;

        await _socketService.connect();
        await BackgroundLocationService.startService();
      } else {
        state = DriverStatus.offline;
        BackgroundLocationService.stopService();
        _socketService.disconnect();
      }

      unawaited(_syncStatus(goingOnline ? 'online' : 'offline'));
    } catch (e) {
      debugPrint('Failed to toggle duty: $e');
      if (goingOnline) {
        state = DriverStatus.offline;
      }
    }
  }

  Future<void> _syncStatus(String status) async {
    try {
      final dioClient = ref.read(dioClientProvider);
      await dioClient.post(ApiEndpoints.updateStatus, data: {'status': status});
    } catch (e) {
      debugPrint('Failed to update status on server: $e');
    }
  }

  void setStatus(DriverStatus newStatus) {
    state = newStatus;
  }
}
