import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../providers/room_provider.dart';
import '../../utils/constants.dart';

class RoomDetailScreen extends StatefulWidget {
  final String roomId;

  const RoomDetailScreen({super.key, required this.roomId});

  @override
  State<RoomDetailScreen> createState() => _RoomDetailScreenState();
}

class _RoomDetailScreenState extends State<RoomDetailScreen> {
  int _currentImageIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<RoomProvider>(context, listen: false)
          .getRoomById(widget.roomId);
    });
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<RoomProvider>(
        builder: (context, roomProvider, child) {
          if (roomProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final room = roomProvider.selectedRoom;
          if (room == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: AppColors.error),
                  const SizedBox(height: 16),
                  const Text('Không tìm thấy thông tin phòng'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Quay lại'),
                  ),
                ],
              ),
            );
          }

          return CustomScrollView(
            slivers: [
              // App Bar with Images
              SliverAppBar(
                expandedHeight: 300,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (room.images != null && room.images!.isNotEmpty)
                        PageView.builder(
                          itemCount: room.images!.length,
                          onPageChanged: (index) {
                            setState(() => _currentImageIndex = index);
                          },
                          itemBuilder: (context, index) {
                            return CachedNetworkImage(
                              imageUrl: room.images![index],
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                color: AppColors.greyLight,
                                child: const Center(child: CircularProgressIndicator()),
                              ),
                              errorWidget: (context, url, error) => Container(
                                color: AppColors.greyLight,
                                child: const Icon(Icons.error, size: 48),
                              ),
                            );
                          },
                        )
                      else
                        Container(
                          color: AppColors.greyLight,
                          child: const Icon(Icons.image, size: 64),
                        ),

                      // Gradient Overlay
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 100,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.7),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Image Counter
                      if (room.images != null && room.images!.length > 1)
                        Positioned(
                          bottom: 16,
                          right: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(AppSizes.radiusCircle),
                            ),
                            child: Text(
                              '${_currentImageIndex + 1}/${room.images!.length}',
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              // Content
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title & Price
                    Padding(
                      padding: const EdgeInsets.all(AppSizes.paddingLarge),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  room.title ?? '',
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: room.status == 'Còn trống'
                                      ? AppColors.success
                                      : AppColors.grey,
                                  borderRadius: BorderRadius.circular(AppSizes.radiusCircle),
                                ),
                                child: Text(
                                  room.status ?? '',
                                  style: const TextStyle(
                                    color: AppColors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Price
                          Text(
                            '${(room.price ?? 0).toStringAsFixed(0)}đ/tháng',
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),

                          // Location
                          Row(
                            children: [
                              const Icon(Icons.location_on, color: AppColors.textSecondary),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '${room.address}, ${room.district}, ${room.city}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const Divider(),

                    // Room Info
                    Padding(
                      padding: const EdgeInsets.all(AppSizes.paddingLarge),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Thông tin phòng',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),

                          Row(
                            children: [
                              Expanded(
                                child: _buildInfoItem(
                                  Icons.crop_square,
                                  'Diện tích',
                                  '${room.area}m²',
                                ),
                              ),
                              Expanded(
                                child: _buildInfoItem(
                                  Icons.home,
                                  'Loại phòng',
                                  room.roomType ?? '',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          Row(
                            children: [
                              Expanded(
                                child: _buildInfoItem(
                                  Icons.account_balance_wallet,
                                  'Đặt cọc',
                                  '${(room.deposit ?? 0).toStringAsFixed(0)}đ',
                                ),
                              ),
                              Expanded(
                                child: _buildInfoItem(
                                  Icons.visibility,
                                  'Lượt xem',
                                  '${room.views ?? 0}',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const Divider(),

                    // Utilities
                    Padding(
                      padding: const EdgeInsets.all(AppSizes.paddingLarge),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Chi phí dịch vụ',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),

                          _buildUtilityItem('Điện', room.electricityPrice ?? 'N/A'),
                          _buildUtilityItem('Nước', room.waterPrice ?? 'N/A'),
                          _buildUtilityItem('Internet', room.internetPrice ?? 'N/A'),
                        ],
                      ),
                    ),

                    const Divider(),

                    // Amenities
                    if (room.amenities != null && room.amenities!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.all(AppSizes.paddingLarge),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Tiện nghi',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),

                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: room.amenities!.entries.map((entry) {
                                if (entry.value) {
                                  return Chip(
                                    avatar: Icon(
                                      _getAmenityIcon(entry.key),
                                      size: 18,
                                    ),
                                    label: Text(_getAmenityName(entry.key)),
                                    backgroundColor: AppColors.primaryLight.withOpacity(0.2),
                                  );
                                }
                                return const SizedBox();
                              }).toList(),
                            ),
                          ],
                        ),
                      ),

                    const Divider(),

                    // Description
                    Padding(
                      padding: const EdgeInsets.all(AppSizes.paddingLarge),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Mô tả',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            room.description ?? 'Không có mô tả',
                            style: const TextStyle(
                              fontSize: 16,
                              height: 1.5,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Divider(),

                    // Contact Info
                    Padding(
                      padding: const EdgeInsets.all(AppSizes.paddingLarge),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Thông tin liên hệ',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),

                          _buildContactItem(
                            Icons.person,
                            'Chủ nhà',
                            room.ownerName ?? 'N/A',
                          ),
                          const SizedBox(height: 12),
                          _buildContactItem(
                            Icons.phone,
                            'Số điện thoại',
                            room.ownerPhone ?? 'N/A',
                          ),
                          const SizedBox(height: 12),
                          _buildContactItem(
                            Icons.email,
                            'Email',
                            room.ownerEmail ?? 'N/A',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ],
          );
        },
      ),

      // Bottom Action Bar
      bottomNavigationBar: Consumer<RoomProvider>(
        builder: (context, roomProvider, child) {
          final room = roomProvider.selectedRoom;
          if (room == null) return const SizedBox();

          return Container(
            padding: const EdgeInsets.all(AppSizes.paddingMedium),
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        if (room.ownerPhone != null) {
                          _makePhoneCall(room.ownerPhone!);
                        }
                      },
                      icon: const Icon(Icons.phone),
                      label: const Text('Gọi điện'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Tính năng đang phát triển'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.check_circle),
                      label: const Text('Thuê phòng'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, size: 32, color: AppColors.primary),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildUtilityItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  IconData _getAmenityIcon(String key) {
    switch (key) {
      case 'wifi':
        return Icons.wifi;
      case 'airConditioner':
        return Icons.ac_unit;
      case 'parking':
        return Icons.local_parking;
      case 'kitchen':
        return Icons.kitchen;
      case 'washingMachine':
        return Icons.local_laundry_service;
      case 'refrigerator':
        return Icons.kitchen;
      case 'waterHeater':
        return Icons.hot_tub;
      case 'security':
        return Icons.security;
      default:
        return Icons.check_circle;
    }
  }

  String _getAmenityName(String key) {
    switch (key) {
      case 'wifi':
        return 'Wifi';
      case 'airConditioner':
        return 'Điều hòa';
      case 'parking':
        return 'Chỗ đậu xe';
      case 'kitchen':
        return 'Nhà bếp';
      case 'washingMachine':
        return 'Máy giặt';
      case 'refrigerator':
        return 'Tủ lạnh';
      case 'waterHeater':
        return 'Nóng lạnh';
      case 'security':
        return 'An ninh 24/7';
      default:
        return key;
    }
  }
}