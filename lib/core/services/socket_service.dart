import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;
import '../constants/app_constants.dart';
import '../storage/secure_storage_provider.dart';

final socketServiceProvider = Provider<SocketService>((ref) {
  final secureStorage = ref.watch(secureStorageProvider);
  return SocketService(secureStorage);
});

class SocketService {
  final dynamic _secureStorage;
  io.Socket? _socket;

  SocketService(this._secureStorage);

  Future<void> connect() async {
    if (_socket?.connected == true) return;

    final token = await _secureStorage.read(key: AppConstants.tokenKey);
    final driverId = await _secureStorage.read(key: AppConstants.userIdKey);

    if (token == null) return;

    if (_socket == null) {
      _socket = io.io(
        AppConstants.socketUrl,
        io.OptionBuilder()
            .setTransports(['websocket'])
            .disableAutoConnect()
            .setExtraHeaders({'Authorization': 'Bearer $token'})
            .build(),
      );

      _socket?.onConnect((_) {
        debugPrint('Socket connected');
        _socket?.emit('join', 'private-driver-$driverId');
      });
    }

    _socket?.connect();

    _socket?.onDisconnect((_) {
      debugPrint('Socket disconnected');
    });
  }

  void disconnect() {
    _socket?.disconnect();
    _socket?.dispose();
    _socket = null;
  }

  void emit(String event, dynamic data) {
    _socket?.emit(event, data);
  }

  void listen(String event, Function(dynamic) callback) {
    _socket?.on(event, callback);
  }

  void removeListener(String event) {
    _socket?.off(event);
  }
}
