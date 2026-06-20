import 'dart:async';
import 'package:face_attendance/config/env.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebsocketService {
  WebSocketChannel? _channel;

  void connect() {
    _channel = WebSocketChannel.connect(Uri.parse(Env.wsUrl));
  }

  Stream<dynamic> get stream => _channel?.stream ?? const Stream.empty();

  void send(dynamic message) {
    _channel?.sink.add(message);
  }

  void disconnect() {
    if (_channel != null) {
      unawaited(_channel!.sink.close());
    }
  }
}
