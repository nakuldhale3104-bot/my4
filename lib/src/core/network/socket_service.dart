import 'package:smart_cafe_frontend/src/core/config/env.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class SocketService {
  SocketService()
      : _socket = io.io(
          AppEnv.socketUrl,
          <String, dynamic>{
            'transports': <String>['websocket'],
            'autoConnect': false,
            'reconnection': true,
            'reconnectionAttempts': 50,
            'reconnectionDelay': 500,
            'reconnectionDelayMax': 5000,
          },
        );

  final io.Socket _socket;

  io.Socket get client => _socket;

  void connect() {
    if (!_socket.connected) {
      _socket.connect();
    }
  }

  void dispose() {
    _socket.dispose();
  }
}
