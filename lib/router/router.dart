import 'package:face_attendance/screens/attend/attend.dart';
import 'package:face_attendance/screens/auth/login.dart';
import 'package:face_attendance/screens/enroll/enroll.dart';
import 'package:face_attendance/screens/report/report.dart';
import 'package:face_attendance/screens/user/detail.dart';
import 'package:face_attendance/screens/user/list.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/attend',
      builder: (context, state) => const AttendScreen(),
    ),
    GoRoute(
      path: '/enroll',
      builder: (context, state) => const EnrollScreen(),
    ),
    GoRoute(
      path: '/users',
      builder: (context, state) => const UserListScreen(),
    ),
    GoRoute(
      path: '/users/:id',
      builder: (context, state) => const UserDetailScreen(),
    ),
    GoRoute(
      path: '/report',
      builder: (context, state) => const ReportScreen(),
    ),
  ],
);
