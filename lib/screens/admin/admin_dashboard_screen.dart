import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../config/routes.dart';
import '../../providers/auth_provider.dart';
import '../../services/api_service.dart';
import '../../utils/constants.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final _apiService = ApiService();
  Map<String, dynamic>? _statistics;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStatistics();
  }

  Future<void> _loadStatistics() async {
    setState(() => _isLoading = true);
    try {
      final stats = await _apiService.getStatistics();
      setState(() {
        _statistics = stats;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trang quản trị'),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () => context.go(AppRoutes.home),
            tooltip: 'Về trang chủ',
          ),
        ],
      ),
      drawer: _buildDrawer(context),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: _loadStatistics,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Card
              Consumer<AuthProvider>(
                builder: (context, authProvider, child) {
                  return Card(
                    color: AppColors.primary,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSizes.paddingLarge),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.admin_panel_settings,
                            size: 48,
                            color: AppColors.white,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Xin chào, ${authProvider.currentUser?.fullName ?? "Admin"}!',
                                  style: const TextStyle(
                                    color: AppColors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Chào mừng đến trang quản trị',
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 24),

              // Statistics Grid
              Text(
                'Thống kê tổng quan',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.3,
                children: [
                  _buildStatCard(
                    'Tổng phòng trọ',
                    '${_statistics?['totalRooms'] ?? 0}',
                    Icons.apartment,
                    AppColors.primary,
                  ),
                  _buildStatCard(
                    'Phòng còn trống',
                    '${_statistics?['availableRooms'] ?? 0}',
                    Icons.check_circle,
                    AppColors.success,
                  ),
                  _buildStatCard(
                    'Phòng đã thuê',
                    '${_statistics?['rentedRooms'] ?? 0}',
                    Icons.home,
                    AppColors.warning,
                  ),
                  _buildStatCard(
                    'Người dùng',
                    '${_statistics?['totalUsers'] ?? 0}',
                    Icons.people,
                    AppColors.info,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Revenue Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingLarge),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.account_balance_wallet,
                            color: AppColors.success,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Doanh thu',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Tổng doanh thu',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${(_statistics?['totalRevenue'] ?? 0).toStringAsFixed(0)}đ',
                                style: const TextStyle(
                                  color: AppColors.success,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                'Tháng này',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${(_statistics?['monthlyRevenue'] ?? 0).toStringAsFixed(0)}đ',
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Quick Actions
              Text(
                'Thao tác nhanh',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),

              _buildQuickActionCard(
                'Quản lý người dùng',
                'Quản lý tài khoản và phân quyền',
                Icons.people,
                AppColors.primary,
                    () => context.go(AppRoutes.userManagement),
              ),
              _buildQuickActionCard(
                'Quản lý phòng trọ',
                'Duyệt và quản lý tin đăng phòng',
                Icons.apartment,
                AppColors.success,
                    () => context.go(AppRoutes.roomManagement),
              ),
              _buildQuickActionCard(
                'Quản lý tin tức',
                'Quản lý bài viết và danh mục',
                Icons.article,
                AppColors.warning,
                    () => context.go(AppRoutes.postManagement),
              ),
              _buildQuickActionCard(
                'Thống kê báo cáo',
                'Xem báo cáo chi tiết',
                Icons.bar_chart,
                AppColors.info,
                    () => context.go(AppRoutes.statistics),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingMedium),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 12),
            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionCard(
      String title,
      String subtitle,
      IconData icon,
      Color color,
      VoidCallback onTap,
      ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              final user = authProvider.currentUser;
              return UserAccountsDrawerHeader(
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                ),
                accountName: Text(user?.fullName ?? 'Admin'),
                accountEmail: Text(user?.email ?? ''),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: AppColors.white,
                  child: Text(
                    (user?.fullName?.substring(0, 1) ?? 'A').toUpperCase(),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text('Tổng quan'),
            onTap: () {
              Navigator.pop(context);
              context.go(AppRoutes.adminDashboard);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text('Quản lý người dùng'),
            onTap: () {
              Navigator.pop(context);
              context.go(AppRoutes.userManagement);
            },
          ),
          ListTile(
            leading: const Icon(Icons.apartment),
            title: const Text('Quản lý phòng trọ'),
            onTap: () {
              Navigator.pop(context);
              context.go(AppRoutes.roomManagement);
            },
          ),
          ListTile(
            leading: const Icon(Icons.article),
            title: const Text('Quản lý tin tức'),
            onTap: () {
              Navigator.pop(context);
              context.go(AppRoutes.postManagement);
            },
          ),
          ListTile(
            leading: const Icon(Icons.workspace_premium),
            title: const Text('Quản lý gói tin'),
            onTap: () {
              Navigator.pop(context);
              context.go(AppRoutes.packageManagement);
            },
          ),
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('Quản lý thông báo'),
            onTap: () {
              Navigator.pop(context);
              context.go(AppRoutes.notificationManagement);
            },
          ),
          ListTile(
            leading: const Icon(Icons.bar_chart),
            title: const Text('Thống kê báo cáo'),
            onTap: () {
              Navigator.pop(context);
              context.go(AppRoutes.statistics);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Về trang chủ'),
            onTap: () {
              Navigator.pop(context);
              context.go(AppRoutes.home);
            },
          ),
        ],
      ),
    );
  }
}