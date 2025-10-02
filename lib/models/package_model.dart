
import 'package:json_annotation/json_annotation.dart';

part 'package_model.g.dart';

@JsonSerializable()
class PackageModel {
  final String? id;
  final String? name;
  final String? description;
  final double? price;
  final int? duration; // số ngày
  final int? postLimit; // số tin đăng
  final bool? isFeatured; // tin nổi bật
  final bool? isActive;
  final List<String>? features;
  final String? type; // 'basic', 'premium', 'vip'

  PackageModel({
    this.id,
    this.name,
    this.description,
    this.price,
    this.duration,
    this.postLimit,
    this.isFeatured,
    this.isActive,
    this.features,
    this.type,
  });

  factory PackageModel.fromJson(Map<String, dynamic> json) => _$PackageModelFromJson(json);
  Map<String, dynamic> toJson() => _$PackageModelToJson(this);

  static List<PackageModel> getMockPackages() {
    return [
      PackageModel(
        id: '1',
        name: 'Gói Cơ Bản',
        description: 'Gói dành cho người mới bắt đầu',
        price: 50000,
        duration: 7,
        postLimit: 3,
        isFeatured: false,
        isActive: true,
        type: 'basic',
        features: [
          'Đăng tối đa 3 tin',
          'Thời hạn 7 ngày',
          'Hiển thị thông thường',
          'Hỗ trợ cơ bản',
        ],
      ),
      PackageModel(
        id: '2',
        name: 'Gói Tiêu Chuẩn',
        description: 'Gói phổ biến nhất cho chủ trọ',
        price: 150000,
        duration: 30,
        postLimit: 10,
        isFeatured: false,
        isActive: true,
        type: 'standard',
        features: [
          'Đăng tối đa 10 tin',
          'Thời hạn 30 ngày',
          'Ưu tiên hiển thị',
          'Hỗ trợ 24/7',
          'Thống kê lượt xem',
        ],
      ),
      PackageModel(
        id: '3',
        name: 'Gói Premium',
        description: 'Gói cao cấp với nhiều tính năng',
        price: 300000,
        duration: 30,
        postLimit: 20,
        isFeatured: true,
        isActive: true,
        type: 'premium',
        features: [
          'Đăng tối đa 20 tin',
          'Thời hạn 30 ngày',
          'Tin nổi bật trang chủ',
          'Hỗ trợ VIP 24/7',
          'Thống kê chi tiết',
          'Đẩy tin tự động',
          'Quảng cáo Facebook miễn phí',
        ],
      ),
      PackageModel(
        id: '4',
        name: 'Gói VIP',
        description: 'Gói dành riêng cho doanh nghiệp',
        price: 1000000,
        duration: 90,
        postLimit: 100,
        isFeatured: true,
        isActive: true,
        type: 'vip',
        features: [
          'Đăng không giới hạn tin',
          'Thời hạn 90 ngày',
          'Hiển thị ưu tiên cao nhất',
          'Hỗ trợ riêng 24/7',
          'Thống kê chuyên sâu',
          'Đẩy tin tự động mỗi 2h',
          'Quảng cáo đa kênh',
          'Badge VIP',
          'API riêng',
        ],
      ),
    ];
  }
}

@JsonSerializable()
class TransactionModel {
  final String? id;
  final String? userId;
  final String? userName;
  final String? packageId;
  final String? packageName;
  final double? amount;
  final String? status; // 'pending', 'completed', 'failed'
  final String? paymentMethod; // 'momo', 'banking', 'zalopay'
  final String? transactionCode;
  final DateTime? createdAt;
  final DateTime? completedAt;

  TransactionModel({
    this.id,
    this.userId,
    this.userName,
    this.packageId,
    this.packageName,
    this.amount,
    this.status,
    this.paymentMethod,
    this.transactionCode,
    this.createdAt,
    this.completedAt,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) => _$TransactionModelFromJson(json);
  Map<String, dynamic> toJson() => _$TransactionModelToJson(this);

  static List<TransactionModel> getMockTransactions() {
    return [
      TransactionModel(
        id: '1',
        userId: '3',
        userName: 'Lê Văn User',
        packageId: '2',
        packageName: 'Gói Tiêu Chuẩn',
        amount: 150000,
        status: 'completed',
        paymentMethod: 'momo',
        transactionCode: 'MOMO123456789',
        createdAt: DateTime.now().subtract(Duration(days: 5)),
        completedAt: DateTime.now().subtract(Duration(days: 5, hours: 2)),
      ),
      TransactionModel(
        id: '2',
        userId: '4',
        userName: 'Phạm Thị Chủ Trọ',
        packageId: '3',
        packageName: 'Gói Premium',
        amount: 300000,
        status: 'completed',
        paymentMethod: 'banking',
        transactionCode: 'BANK987654321',
        createdAt: DateTime.now().subtract(Duration(days: 2)),
        completedAt: DateTime.now().subtract(Duration(days: 2, hours: 1)),
      ),
      TransactionModel(
        id: '3',
        userId: '3',
        userName: 'Lê Văn User',
        packageId: '1',
        packageName: 'Gói Cơ Bản',
        amount: 50000,
        status: 'pending',
        paymentMethod: 'zalopay',
        transactionCode: 'ZALO456789123',
        createdAt: DateTime.now().subtract(Duration(hours: 2)),
        completedAt: null,
      ),
    ];
  }
}

@JsonSerializable()
class NotificationModel {
  final String? id;
  final String? title;
  final String? message;
  final String? type; // 'info', 'success', 'warning', 'error'
  final bool? isRead;
  final String? userId;
  final DateTime? createdAt;
  final Map<String, dynamic>? data;

  NotificationModel({
    this.id,
    this.title,
    this.message,
    this.type,
    this.isRead,
    this.userId,
    this.createdAt,
    this.data,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) => _$NotificationModelFromJson(json);
  Map<String, dynamic> toJson() => _$NotificationModelToJson(this);

  static List<NotificationModel> getMockNotifications() {
    return [
      NotificationModel(
        id: '1',
        title: 'Thanh toán thành công',
        message: 'Bạn đã thanh toán thành công gói Tiêu Chuẩn với số tiền 150,000đ',
        type: 'success',
        isRead: false,
        userId: '3',
        createdAt: DateTime.now().subtract(Duration(hours: 2)),
        data: {'packageId': '2', 'transactionId': '1'},
      ),
      NotificationModel(
        id: '2',
        title: 'Tin đăng mới được duyệt',
        message: 'Tin đăng "Phòng trọ cao cấp Quận 1" của bạn đã được duyệt',
        type: 'info',
        isRead: false,
        userId: '4',
        createdAt: DateTime.now().subtract(Duration(hours: 5)),
        data: {'roomId': '1'},
      ),
      NotificationModel(
        id: '3',
        title: 'Gói sắp hết hạn',
        message: 'Gói của bạn sẽ hết hạn sau 3 ngày nữa. Vui lòng gia hạn để tiếp tục đăng tin',
        type: 'warning',
        isRead: true,
        userId: '3',
        createdAt: DateTime.now().subtract(Duration(days: 2)),
        data: {'packageId': '1'},
      ),
      NotificationModel(
        id: '4',
        title: 'Chào mừng bạn đến với Mojoin',
        message: 'Cảm ơn bạn đã đăng ký tài khoản. Hãy bắt đầu tìm kiếm phòng trọ phù hợp ngay!',
        type: 'info',
        isRead: true,
        userId: '5',
        createdAt: DateTime.now().subtract(Duration(days: 5)),
        data: {},
      ),
    ];
  }
}