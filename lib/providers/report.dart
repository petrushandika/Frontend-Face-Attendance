import 'package:flutter/material.dart';

class ReportProvider extends ChangeNotifier {
  bool _isExporting = false;

  bool get isExporting => _isExporting;

  Future<void> exportReport() async {
    _isExporting = true;
    notifyListeners();

    await Future<void>.delayed(const Duration(seconds: 2));

    _isExporting = false;
    notifyListeners();
  }
}
