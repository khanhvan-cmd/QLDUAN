import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../services/api_service.dart';
import '../../models/package_model.dart';
import '../../utils/constants.dart';

class PackageManagementScreen extends StatefulWidget {
  const PackageManagementScreen({super.key});

  @override
  State<PackageManagementScreen> createState() =>
      _PackageManagementScreenState();
}

class _PackageManagementScreenState extends State<PackageManagementScreen> {
  final _apiService = ApiService();
  List<PackageModel> _packages = [];
  List<TransactionModel> _transactions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      final packages = await _apiService.getPackages();
      final transactions = await _apiService.getTransactions();
      setState(() {
        _packages = packages;
        _transactions = transactions;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  void _showPackageDetailDialog(PackageModel package) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(package.name ?? ''),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                package.description ?? '',
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 16),
              _buildDetailRow('Giá', '${package.price?.toStringAsFixed(0)}đ'),
              _buildDetailRow('Thời hạn', '${package.duration} ngày'),
              _buildDetailRow('Số tin đăng', '${package.postLimit}'),
              _buildDetailRow(
                  'Nổi bật', package.isFeatured == true ? 'Có' : 'Không'),
              _buildDetailRow(
                  'Trạng thái', package.isActive == true ? 'Hoạt động' : 'Ngừng'),
              const SizedBox(height: 12),
              const Text(
                'Tính năng:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              if (package.features != null)
                ...package.features!.map(
                      (feature) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check_circle,
                            size: 16, color: AppColors.success),
                        const SizedBox(width: 8),
                        Expanded(child: Text(feature)),
                      ],
                    ),
                  ),
                ),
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
              _showEditPackageDialog(package);
            },
            child: const Text('Chỉnh sửa'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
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

  void _showEditPackageDialog(PackageModel package) {
    final nameController = TextEditingController(text: package.name);
    final priceController =
    TextEditingController(text: package.price?.toString());
    final durationController =
    TextEditingController(text: package.duration?.toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chỉnh sửa gói'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Tên gói',
                  prefixIcon: Icon(Icons.workspace_premium),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: priceController,
                decoration: const InputDecoration(
                  labelText: 'Giá',
                  prefixIcon: Icon(Icons.attach_money),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: durationController,
                decoration: const InputDecoration(
                  labelText: 'Thời hạn (ngày)',
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Cập nhật gói thành công'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
  }

  void _showTransactionDetail(TransactionModel transaction) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chi tiết giao dịch'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('Mã GD', transaction.transactionCode ?? ''),
            _buildDetailRow('Người dùng', transaction.userName ?? ''),
            _buildDetailRow('Gói', transaction.packageName ?? ''),
            _buildDetailRow(
                'Số tiền', '${transaction.amount?.toStringAsFixed(0)}đ'),
            _buildDetailRow('Phương thức',
                _getPaymentMethodText(transaction.paymentMethod ?? '')),
            _buildDetailRow(
                'Trạng thái', _getStatusText(transaction.status ?? '')),
            if (transaction.createdAt != null)
              _buildDetailRow(
                'Thời gian',
                DateFormat('dd/MM/yyyy HH:mm').format(transaction.createdAt!),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
          if (transaction.status == 'pending')
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Đã duyệt giao dịch'),
                    backgroundColor: AppColors.success,
                  ),
                );
              },
              child: const Text('Duyệt'),
            ),
        ],
      ),
    );
  }

  String _getPaymentMethodText(String method) {
    switch (method) {
      case 'momo':
        return 'MoMo';
      case 'banking':
        return 'Chuyển khoản';
      case 'zalopay':
        return 'ZaloPay';
      default:
        return method;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'completed':
        return 'Hoàn thành';
      case 'pending':
        return 'Chờ xử lý';
      case 'failed':
        return 'Thất bại';
      default:
        return status;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'completed':
        return AppColors.success;
      case 'pending':
        return AppColors.warning;
      case 'failed':
        return AppColors.error;
      default:
        return AppColors.grey;
    }
  }

  Color _getPackageColor(String? type) {
    switch (type) {
      case 'vip':
        return AppColors.accent;
      case 'premium':
        return AppColors.primary;
      case 'standard':
        return AppColors.success;
      default:
        return AppColors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Quản lý gói tin'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Gói dịch vụ'),
              Tab(text: 'Giao dịch'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Packages Tab
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
              onRefresh: _loadData,
              child: ListView.builder(
                padding:
                const EdgeInsets.all(AppSizes.paddingMedium),
                itemCount: _packages.length,
                itemBuilder: (context, index) {
                  final package = _packages[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: InkWell(
                      onTap: () => _showPackageDetailDialog(package),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: _getPackageColor(package.type)
                                        .withOpacity(0.1),
                                    borderRadius:
                                    BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    Icons.workspace_premium,
                                    color:
                                    _getPackageColor(package.type),
                                    size: 32,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        package.name ?? '',
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${package.price?.toStringAsFixed(0)}đ / ${package.duration} ngày',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: _getPackageColor(
                                              package.type),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: package.isActive == true
                                        ? AppColors.success
                                        : AppColors.grey,
                                    borderRadius:
                                    BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    package.isActive == true
                                        ? 'Hoạt động'
                                        : 'Ngừng',
                                    style: const TextStyle(
                                      color: AppColors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              package.description ?? '',
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              children: [
                                Chip(
                                  label: Text('${package.postLimit} tin'),
                                  backgroundColor: AppColors.greyLight,
                                  labelStyle:
                                  const TextStyle(fontSize: 11),
                                ),
                                if (package.isFeatured == true)
                                  const Chip(
                                    label: Text('Nổi bật'),
                                    backgroundColor: AppColors.accent,
                                    labelStyle: TextStyle(
                                      fontSize: 11,
                                      color: AppColors.white,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Transactions Tab
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
              onRefresh: _loadData,
              child: ListView.builder(
                padding:
                const EdgeInsets.all(AppSizes.paddingMedium),
                itemCount: _transactions.length,
                itemBuilder: (context, index) {
                  final transaction = _transactions[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: _getStatusColor(
                            transaction.status ?? ''),
                        child: Icon(
                          transaction.status == 'completed'
                              ? Icons.check
                              : transaction.status == 'pending'
                              ? Icons.access_time
                              : Icons.close,
                          color: AppColors.white,
                        ),
                      ),
                      title: Text(
                        transaction.packageName ?? '',
                        style:
                        const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(transaction.userName ?? ''),
                          const SizedBox(height: 4),
                          Text(
                            _getPaymentMethodText(
                                transaction.paymentMethod ?? ''),
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${transaction.amount?.toStringAsFixed(0)}đ',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: _getStatusColor(
                                  transaction.status ?? ''),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _getStatusText(transaction.status ?? ''),
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      onTap: () => _showTransactionDetail(transaction),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
