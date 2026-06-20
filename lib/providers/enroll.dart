import 'package:flutter/material.dart';

class EnrollProvider extends ChangeNotifier {
  bool _isUploading = false;

  bool get isUploading => _isUploading;

  Future<void> enrollFace(String userId, List<String> imagePaths) async {
    _isUploading = true;
    notifyListeners();

    // Simulating face enrollment API call
    await Future<void>.delayed(const Duration(seconds: 2));

    _isUploading = false;
    notifyListeners();
  }
}
