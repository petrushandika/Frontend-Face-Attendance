import 'dart:async';
import 'package:camera/camera.dart';

class CameraService {
  CameraController? _controller;
  List<CameraDescription> _cameras = [];

  Future<void> initialize() async {
    _cameras = await availableCameras();
    if (_cameras.isNotEmpty) {
      _controller = CameraController(
        _cameras.first,
        ResolutionPreset.medium,
        enableAudio: false,
      );
      await _controller?.initialize();
    }
  }

  CameraController? get controller => _controller;

  void dispose() {
    final c = _controller;
    if (c != null) {
      unawaited(c.dispose());
    }
  }
}
