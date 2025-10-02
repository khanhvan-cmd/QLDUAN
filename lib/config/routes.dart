import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/user/home_screen.dart';
import '../screens/user/room_list_screen.dart';
import '../screens/user/room_detail_screen.dart';
import '../screens/user/post_list_screen.dart';
import '../screens/user/post_detail_screen.dart';
import '../screens/user/profile_screen.dart';
import '../screens/admin/admin_dashboard_screen.dart';
import '../screens/admin/user_management_screen.dart';
import '../screens/admin/room_management_screen.dart';
import '../screens/admin/post_management_screen.dart';
import '../screens/admin/package_management_screen.dart';
import '../screens/admin/notification_management_screen.dart';
import '../screens/admin/statistics_screen.dart';
import '../services/auth_service.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String roomList = '/rooms';
  static const String roomDetail = '/rooms/:id';
  static const String postList = '/posts';
  static const String postDetail = '/posts/:id';
  static const String profile = '/profile';

  // Admin routes
  static const String adminDashboard = '/admin';
  static const String userManagement = '/admin/users';
  static const String roomManagement = '/admin/rooms';
  static const String postManagement = '/admin/posts';
  static const String packageManagement = '/admin/packages';
  static const String notificationManagement = '/admin/notifications';
  static const String statistics = '/admin/statistics';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    redirect: (context, state) async {
      final authService = AuthService();
      final isLoggedIn = await authService.isLoggedIn();
      final currentPath = state.uri.path;

      // Nếu đang ở splash, không redirect
      if (currentPath == splash) {
        return null;
      }

      // Nếu chưa đăng nhập và không phải trang login/register
      if (!isLoggedIn &&
          currentPath != login &&
          currentPath != register) {
        return login;
      }

      // Nếu đã đăng nhập và đang ở trang login/register
      if (isLoggedIn &&
          (currentPath == login || currentPath == register)) {
        return home;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: roomList,
        builder: (context, state) => const RoomListScreen(),
      ),
      GoRoute(
        path: roomDetail,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return RoomDetailScreen(roomId: id);
        },
      ),
      GoRoute(
        path: postList,
        builder: (context, state) => const PostListScreen(),
      ),
      GoRoute(
        path: postDetail,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return PostDetailScreen(postId: id);
        },
      ),
      GoRoute(
        path: profile,
        builder: (context, state) => const ProfileScreen(),
      ),

      // Admin routes
      GoRoute(
        path: adminDashboard,
        builder: (context, state) => const AdminDashboardScreen(),
      ),
      GoRoute(
        path: userManagement,
        builder: (context, state) => const UserManagementScreen(),
      ),
      GoRoute(
        path: roomManagement,
        builder: (context, state) => const RoomManagementScreen(),
      ),
      GoRoute(
        path: postManagement,
        builder: (context, state) => const PostManagementScreen(),
      ),
      GoRoute(
        path: packageManagement,
        builder: (context, state) => const PackageManagementScreen(),
      ),
      GoRoute(
        path: notificationManagement,
        builder: (context, state) => const NotificationManagementScreen(),
      ),
      GoRoute(
        path: statistics,
        builder: (context, state) => const StatisticsScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Không tìm thấy trang',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              state.uri.path,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(home),
              child: const Text('Về trang chủ'),
            ),
          ],
        ),
      ),
    ),
  );
}