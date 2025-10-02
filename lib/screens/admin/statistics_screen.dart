import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../services/api_service.dart';
import '../../utils/constants.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  final _apiService = ApiService();
  Map<String, dynamic>? _statistics;
  List<Map<String, dynamic>> _revenueData = [];
  bool _isLoading = true;
  int _selectedMonths = 6;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      final stats = await _apiService.getStatistics();
      final revenue = await _apiService.getRevenueChart(months: _selectedMonths);
      setState(() {
        _statistics = stats;
        _revenueData = revenue;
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
        title: const Text('Thống kê báo cáo'),
        actions: [
          PopupMenuButton<int>(
            icon: const Icon(Icons.calendar_month),
            onSelected: (value) {
              setState(() => _selectedMonths = value);
              _loadData();
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 3, child: Text('3 tháng')),
              const PopupMenuItem(value: 6, child: Text('6 tháng')),
              const PopupMenuItem(value: 12, child: Text('12 tháng')),
            ],
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: _loadData,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Overview Stats
              Text(
                'Tổng quan',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.5,
                children: [
                  _buildStatCard(
                    'Tổng doanh thu',
                    '${(_statistics?['totalRevenue'] ?? 0).toStringAsFixed(0)}đ',
                    Icons.account_balance_wallet,
                    AppColors.success,
                  ),
                  _buildStatCard(
                    'Doanh thu tháng',
                    '${(_statistics?['monthlyRevenue'] ?? 0).toStringAsFixed(0)}đ',
                    Icons.trending_up,
                    AppColors.primary,
                  ),
                  _buildStatCard(
                    'Người dùng mới',
                    '${_statistics?['newUsersThisMonth'] ?? 0}',
                    Icons.person_add,
                    AppColors.info,
                  ),
                  _buildStatCard(
                    'Phòng mới',
                    '${_statistics?['newRoomsThisMonth'] ?? 0}',
                    Icons.add_home,
                    AppColors.accent,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Revenue Chart
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingLarge),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Biểu đồ doanh thu',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(
                            '$_selectedMonths tháng',
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      SizedBox(
                        height: 250,
                        child: _buildRevenueChart(),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Room Statistics
              Text(
                'Thống kê phòng trọ',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingLarge),
                  child: Column(
                    children: [
                      _buildProgressItem(
                        'Phòng còn trống',
                        _statistics?['availableRooms'] ?? 0,
                        _statistics?['totalRooms'] ?? 1,
                        AppColors.success,
                      ),
                      const SizedBox(height: 16),
                      _buildProgressItem(
                        'Phòng đã thuê',
                        _statistics?['rentedRooms'] ?? 0,
                        _statistics?['totalRooms'] ?? 1,
                        AppColors.primary,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // User Statistics
              Text(
                'Thống kê người dùng',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingLarge),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildUserStat(
                        'Tổng người dùng',
                        '${_statistics?['totalUsers'] ?? 0}',
                        Icons.people,
                        AppColors.primary,
                      ),
                      Container(
                        width: 1,
                        height: 60,
                        color: AppColors.greyLight,
                      ),
                      _buildUserStat(
                        'Mới tháng này',
                        '${_statistics?['newUsersThisMonth'] ?? 0}',
                        Icons.person_add,
                        AppColors.success,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Posts Statistics
              Text(
                'Thống kê bài viết',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),

              Card(
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.info.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.article,
                      color: AppColors.info,
                    ),
                  ),
                  title: const Text('Tổng bài viết'),
                  trailing: Text(
                    '${_statistics?['totalPosts'] ?? 0}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.info,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRevenueChart() {
    if (_revenueData.isEmpty) {
      return const Center(child: Text('Không có dữ liệu'));
    }

    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 1000000,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: AppColors.greyLight,
              strokeWidth: 1,
            );
          },
        ),
        titlesData: FlTitlesData(
          show: true,
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              interval: 1,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index >= 0 && index < _revenueData.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      _revenueData[index]['month'],
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 10,
                      ),
                    ),
                  );
                }
                return const Text('');
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1000000,
              reservedSize: 50,
              getTitlesWidget: (value, meta) {
                return Text(
                  '${(value / 1000000).toStringAsFixed(0)}M',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 10,
                  ),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        minX: 0,
        maxX: (_revenueData.length - 1).toDouble(),
        minY: 0,
        maxY: (_revenueData.map((e) => e['revenue'] as double).reduce((a, b) => a > b ? a : b) * 1.2),
        lineBarsData: [
          LineChartBarData(
            spots: _revenueData.asMap().entries.map((entry) {
              return FlSpot(
                entry.key.toDouble(),
                entry.value['revenue'],
              );
            }).toList(),
            isCurved: true,
            color: AppColors.primary,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              color: AppColors.primary.withOpacity(0.1),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressItem(String label, int value, int total, Color color) {
    final percentage = (value / total * 100).toInt();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            Text(
              '$value / $total ($percentage%)',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: value / total,
          backgroundColor: AppColors.greyLight,
          color: color,
          minHeight: 8,
        ),
      ],
    );
  }

  Widget _buildUserStat(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, size: 40, color: color),
        const SizedBox(height: 8),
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
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}