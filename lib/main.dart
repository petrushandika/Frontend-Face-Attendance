import 'package:face_attendance/app.dart';
import 'package:face_attendance/providers/attend.dart';
import 'package:face_attendance/providers/auth.dart';
import 'package:face_attendance/providers/enroll.dart';
import 'package:face_attendance/providers/report.dart';
import 'package:face_attendance/providers/user.dart';
import 'package:face_attendance/services/api.dart';
import 'package:face_attendance/services/auth.dart';
import 'package:face_attendance/services/websocket.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final authService = AuthService();
  final apiService = ApiService();
  final websocketService = WebsocketService();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(authService)),
        ChangeNotifierProvider(create: (_) => AttendProvider(websocketService)),
        ChangeNotifierProvider(create: (_) => EnrollProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => ReportProvider()),
        Provider<ApiService>.value(value: apiService),
      ],
      child: const FaceAttendanceApp(),
    ),
  );
}
