import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import '../screens/student/student_login_screen.dart';
import '../screens/student/student_main_screen.dart';
import '../screens/staff/staff_main_screen.dart';
import '../../domain/models/user_type.dart';
import '../../core/constants/app_constants.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: AppConstants.loginRoute,
    redirect: (context, state) {
      final isAuthenticated = authState.isAuthenticated;
      final isLoggingIn = state.matchedLocation == AppConstants.loginRoute;

      if (!isAuthenticated && !isLoggingIn) {
        return AppConstants.loginRoute;
      }

      if (isAuthenticated && isLoggingIn) {
        // Redirect based on user type
        if (authState.user?.userType == UserType.student) {
          return AppConstants.studentHomeRoute;
        } else {
          return AppConstants.staffHomeRoute;
        }
      }

      return null;
    },
    refreshListenable: RouterNotifier(ref),
    routes: [
      GoRoute(
        path: AppConstants.loginRoute,
        name: 'login',
        builder: (context, state) => const StudentLoginScreen(),
      ),
      GoRoute(
        path: AppConstants.studentHomeRoute,
        name: 'student-home',
        builder: (context, state) => const StudentMainScreen(),
        routes: [
          GoRoute(
            path: 'dashboard',
            name: 'student-dashboard',
            builder: (context, state) => const StudentMainScreen(initialIndex: 0),
          ),
          GoRoute(
            path: 'courses',
            name: 'student-courses',
            builder: (context, state) => const StudentMainScreen(initialIndex: 1),
          ),
          GoRoute(
            path: 'settings',
            name: 'student-settings',
            builder: (context, state) => const StudentMainScreen(initialIndex: 2),
          ),
        ],
      ),
      GoRoute(
        path: AppConstants.staffHomeRoute,
        name: 'staff-home',
        builder: (context, state) => const StaffMainScreen(),
        routes: [
          GoRoute(
            path: 'dashboard',
            name: 'staff-dashboard',
            builder: (context, state) => const StaffMainScreen(initialIndex: 0),
          ),
          GoRoute(
            path: 'students',
            name: 'staff-students',
            builder: (context, state) => const StaffMainScreen(initialIndex: 1),
          ),
          GoRoute(
            path: 'courses',
            name: 'staff-courses',
            builder: (context, state) => const StaffMainScreen(initialIndex: 2),
          ),
          GoRoute(
            path: 'settings',
            name: 'staff-settings',
            builder: (context, state) => const StaffMainScreen(initialIndex: 3),
          ),
        ],
      ),
    ],
  );
});

class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen<AuthState>(authProvider, (previous, next) {
      notifyListeners();
    });
  }
}

