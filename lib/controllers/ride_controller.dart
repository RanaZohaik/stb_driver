import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/ride_model.dart';
import '../core/services/socket_service.dart';
import '../core/network/dio_client.dart';
import '../core/network/api_endpoints.dart';

final activeRideProvider = NotifierProvider<ActiveRideNotifier, Ride?>(
  ActiveRideNotifier.new,
);

class ActiveRideNotifier extends Notifier<Ride?> {
  late SocketService _socketService;

  @override
  Ride? build() {
    _socketService = ref.watch(socketServiceProvider);
    _socketService.listen('ride.assigned', _onRideAssigned);
    _socketService.listen('ride.cancelled', _onRideCancelled);

    ref.onDispose(() {
      _socketService.removeListener('ride.assigned');
      _socketService.removeListener('ride.cancelled');
    });

    return null;
  }

  void _onRideAssigned(dynamic data) {
    // Expected to receive full Ride JSON
    try {
      final ride = Ride.fromJson(data);
      state = ride;
    } catch (e) {
      debugPrint('Error parsing assigned ride: $e');
    }
  }

  void _onRideCancelled(dynamic data) {
    // Clear ride if cancelled
    if (state?.id == data['id']) {
      state = null;
    }
  }

  Future<bool> acceptRide(String rideId) async {
    try {
      final dioClient = ref.read(dioClientProvider);
      final response = await dioClient.post(
        ApiEndpoints.acceptRide,
        data: {'ride_id': rideId},
      );
      dioClient.unwrapData(response);

      if (state != null && state!.id == rideId) {
        state = state!.copyWith(status: RideStatus.assigned);
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Failed to accept ride: $e');
      return false;
    }
  }

  Future<void> rejectRide(String rideId) async {
    try {
      final dioClient = ref.read(dioClientProvider);
      await dioClient.post(ApiEndpoints.rejectRide, data: {'ride_id': rideId});
    } catch (e) {
      debugPrint('Failed to call reject API: $e');
    }

    if (state != null && state!.id == rideId) {
      state = null;
    }
  }

  Future<void> updateRideStatus(RideStatus newStatus) async {
    if (state == null) return;
    try {
      final dioClient = ref.read(dioClientProvider);
      await dioClient.patch(
        ApiEndpoints.updateRideStatus,
        data: {'ride_id': state!.id, 'status': newStatus.value},
      );
      state = state!.copyWith(status: newStatus);
    } catch (e) {
      debugPrint('Failed to update ride status: $e');
    }

    if (newStatus == RideStatus.completed ||
        newStatus == RideStatus.cancelled) {
      // Clear ride after a short delay
      Future.delayed(const Duration(seconds: 2), () {
        state = null;
      });
    }
  }

  // Ride updates are received via socket events. No local mocking helpers remain.
}
