import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../services/api_service.dart';
import '../../models/user_model.dart';
import '../../utils/constants.dart';
import '../../config/app_config.dart';

class UserManagementScreen extends StatefulWidget {
  const UserManagementScreen({super.key});

  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  final _apiService = ApiService();
  List<UserModel> _users = [];
  bool _isLoading = true;
  String? _selectedRole;

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    setState(() => _isLoading = true);
    try {
      final users = await _apiService.getUsers(role: _selectedRole);
      setState(() {
        _users = users;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  void _showUserDetailDialog(UserModel user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(user.fullName ?? ''),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (user.avatar != null)
                Center(
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: CachedNetworkImageProvider(user.avatar!),
                  ),
                ),
              const SizedBox(height: 16),
              _buildDetailRow('Email', user.email ?? ''),
              _buildDetailRow('Số điện thoại', user.phone ?? ''),
              _buildDetailRow('Địa chỉ', user.address ?? ''),
              _buildDetailRow('Vai trò', _getRoleText(user.role ?? '')),
              _buildDetailRow('Số dư', '${user.balance?.toStringAsFixed(0) ?? 0}đ'),
              _buildDetailRow('Trạng thái', user.isActive == true ? 'Đang hoạt động' : 'Tạm khóa'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showEditRoleDialog(user);
            },
            child: const Text('Phân quyền'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  void _showEditRoleDialog(UserModel user) {
    String? selectedRole = user.role;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Phân quyền người dùng'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<String>(
                title: const Text('Admin'),
                value: AppConfig.roleAdmin,
                groupValue: selectedRole,
                onChanged: (value) {
                  setDialogState(() => selectedRole = value);
                },
              ),
              RadioListTile<String>(
                title: const Text('Staff'),
                value: AppConfig.roleStaff,
                groupValue: selectedRole,
                onChanged: (value) {
                  setDialogState(() => selectedRole = value);
                },
              ),
              RadioListTile<String>(
                title: const Text('Chủ trọ'),
                value: AppConfig.roleLandlord,
                groupValue: selectedRole,
                onChanged: (value) {
                  setDialogState(() => selectedRole = value);
                },
              ),
              RadioListTile<String>(
                title: const Text('Người dùng'),
                value: AppConfig.roleUser,
                groupValue: selectedRole,
                onChanged: (value) {
                  setDialogState(() => selectedRole = value);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Hủy'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (selectedRole != null) {
                  await _apiService.updateUserRole(user.id!, selectedRole!);
                  Navigator.pop(context);
                  _loadUsers();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Cập nhật vai trò thành công'),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  }
                }
              },
              child: const Text('Lưu'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(UserModel user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xác nhận xóa'),
        content: Text('Bạn có chắc chắn muốn xóa người dùng "${user.fullName}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () async {
              await _apiService.deleteUser(user.id!);
              Navigator.pop(context);
              _loadUsers();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Xóa người dùng thành công'),
                    backgroundColor: AppColors.success,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quản lý người dùng'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.filter_list),
            onSelected: (value) {
              setState(() {
                _selectedRole = value == 'all' ? null : value;
              });
              _loadUsers();
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'all',
                child: Text('Tất cả'),
              ),
              const PopupMenuItem(
                value: AppConfig.roleAdmin,
                child: Text('Admin'),
              ),
              const PopupMenuItem(
                value: AppConfig.roleStaff,
                child: Text('Staff'),
              ),
              const PopupMenuItem(
                value: AppConfig.roleLandlord,
                child: Text('Chủ trọ'),
              ),
              const PopupMenuItem(
                value: AppConfig.roleUser,
                child: Text('Người dùng'),
              ),
            ],
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: _loadUsers,
        child: _users.isEmpty
            ? const Center(child: Text('Không có người dùng'))
            : ListView.builder(
          padding: const EdgeInsets.all(AppSizes.paddingMedium),
          itemCount: _users.length,
          itemBuilder: (context, index) {
            final user = _users[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: user.avatar != null
                      ? CachedNetworkImageProvider(user.avatar!)
                      : null,
                  child: user.avatar == null
                      ? Text(
                    user.fullName?.substring(0, 1).toUpperCase() ?? 'U',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  )
                      : null,
                ),
                title: Text(
                  user.fullName ?? '',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.email ?? ''),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: _getRoleColor(user.role ?? ''),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _getRoleText(user.role ?? ''),
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 11,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          user.isActive == true
                              ? Icons.check_circle
                              : Icons.cancel,
                          size: 16,
                          color: user.isActive == true
                              ? AppColors.success
                              : AppColors.error,
                        ),
                      ],
                    ),
                  ],
                ),
                trailing: PopupMenuButton(
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'view',
                      child: Row(
                        children: [
                          Icon(Icons.info_outline),
                          SizedBox(width: 8),
                          Text('Chi tiết'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'role',
                      child: Row(
                        children: [
                          Icon(Icons.admin_panel_settings),
                          SizedBox(width: 8),
                          Text('Phân quyền'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, color: AppColors.error),
                          SizedBox(width: 8),
                          Text('Xóa', style: TextStyle(color: AppColors.error)),
                        ],
                      ),
                    ),
                  ],
                  onSelected: (value) {
                    switch (value) {
                      case 'view':
                        _showUserDetailDialog(user);
                        break;
                      case 'role':
                        _showEditRoleDialog(user);
                        break;
                      case 'delete':
                        _showDeleteDialog(user);
                        break;
                    }
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  String _getRoleText(String role) {
    switch (role) {
      case AppConfig.roleAdmin:
        return 'Admin';
      case AppConfig.roleStaff:
        return 'Staff';
      case AppConfig.roleLandlord:
        return 'Chủ trọ';
      case AppConfig.roleTenant:
        return 'Người thuê';
      default:
        return 'User';
    }
  }

  Color _getRoleColor(String role) {
    switch (role) {
      case AppConfig.roleAdmin:
        return AppColors.error;
      case AppConfig.roleStaff:
        return AppColors.primary;
      case AppConfig.roleLandlord:
        return AppColors.success;
      default:
        return AppColors.grey;
    }
  }
}