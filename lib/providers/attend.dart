import 'package:face_attendance/services/websocket.dart';
import 'package:flutter/material.dart';

class AttendProvider extends ChangeNotifier {
  AttendProvider(this._websocketService);

  final WebsocketService _websocketService;
  bool _isScanning = false;

  bool get isScanning => _isScanning;

  void startScanning() {
    _websocketService.connect();
    _isScanning = true;
    notifyListeners();
  }

  void stopScanning() {
    _websocketService.disconnect();
    _isScanning = false;
    notifyListeners();
  }
}
