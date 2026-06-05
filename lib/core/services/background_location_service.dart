import 'dart:async';
import 'dart:ui';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geolocator/geolocator.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

import '../constants/app_constants.dart';
import '../network/api_endpoints.dart';

class BackgroundLocationService {
  static final FlutterBackgroundService _service = FlutterBackgroundService();

  static Future<void> initializeService() async {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'stb_driver_foreground', // id
      'Location Tracking', // name
      description: 'This channel is used for tracking driver location in the background.', // description
      importance: Importance.high,
    );

    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();

    if (!kIsWeb) {
      await flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(channel);
    }

    await _service.configure(
      androidConfiguration: AndroidConfiguration(
        onStart: onStart,
        autoStart: false,
        isForegroundMode: true,
        notificationChannelId: 'stb_driver_foreground',
        initialNotificationTitle: 'STB Driver',
        initialNotificationContent: 'Tracking location in background',
        foregroundServiceNotificationId: 888,
      ),
      iosConfiguration: IosConfiguration(
        autoStart: false,
        onForeground: onStart,
        onBackground: onIosBackground,
      ),
    );
  }

  static Future<void> startService() async {
    await _service.startService();
  }

  static void stopService() {
    _service.invoke("stopService");
  }
}

@pragma('vm:entry-point')
Future<bool> onIosBackground(ServiceInstance service) async {
  return true;
}

@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();

  // Load storage dependencies
  const storage = FlutterSecureStorage();
  final token = await storage.read(key: AppConstants.tokenKey);
  final driverId = await storage.read(key: AppConstants.userIdKey);

  // Initialize Socket.io
  io.Socket? socket;
  if (token != null) {
    socket = io.io(
      AppConstants.socketUrl,
      io.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .setExtraHeaders({'Authorization': 'Bearer $token'})
          .build(),
    );

    socket.onConnect((_) {
      debugPrint('[Background] Socket connected');
      if (driverId != null) {
        socket?.emit('join', 'private-driver-$driverId');
      }
    });
    
    socket.onDisconnect((_) {
      debugPrint('[Background] Socket disconnected');
    });

    socket.connect();
  }

  // Initialize Dio
  final dio = Dio(BaseOptions(
    baseUrl: AppConstants.baseUrl,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    },
  ));

  // Listen for stop request from the main isolate
  service.on('stopService').listen((event) {
    debugPrint('[Background] Stopping service...');
    socket?.disconnect();
    socket?.dispose();
    service.stopSelf();
  });

  // Verify location permissions before starting
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    service.stopSelf();
    return;
  }

  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
    service.stopSelf();
    return;
  }

  // Start Location Tracking
  Geolocator.getPositionStream(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.medium,
      distanceFilter: 25,
    ),
  ).listen((Position position) async {
    final payload = {
      'lat': position.latitude,
      'lng': position.longitude,
    };

    // Emit via socket
    socket?.emit('driver.location.updated', payload);
    debugPrint('[Background] Location socket emitted: $payload');

    // Send via API
    try {
      await dio.post(ApiEndpoints.updateLocation, data: payload);
      debugPrint('[Background] Location API sent successfully.');
    } catch (e) {
      debugPrint('[Background] Location API error: $e');
    }

    // Update Foreground Notification status
    if (service is AndroidServiceInstance) {
      service.setForegroundNotificationInfo(
        title: 'STB Driver (Online)',
        content: 'Tracking location: ${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}',
      );
    }
  });
}
