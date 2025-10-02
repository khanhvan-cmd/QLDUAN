import '../models/room_model.dart';
import '../models/room_filter.dart';
import '../models/post_model.dart';
import '../models/package_model.dart';
import '../models/user_model.dart';



class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  // ============ ROOM APIs ============

  // Get all rooms with filter
  Future<List<RoomModel>> getRooms({
    int page = 1,
    int limit = 20,
    RoomFilter? filter,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    var rooms = RoomModel.getMockRooms();

    // Apply filters
    if (filter != null) {
      if (filter.minPrice != null) {
        rooms = rooms.where((r) => (r.price ?? 0) >= filter.minPrice!).toList();
      }
      if (filter.maxPrice != null) {
        rooms = rooms.where((r) => (r.price ?? 0) <= filter.maxPrice!).toList();
      }
      if (filter.district != null && filter.district!.isNotEmpty) {
        rooms = rooms.where((r) => r.district == filter.district).toList();
      }
      if (filter.roomType != null && filter.roomType!.isNotEmpty) {
        rooms = rooms.where((r) => r.roomType == filter.roomType).toList();
      }
      if (filter.status != null && filter.status!.isNotEmpty) {
        rooms = rooms.where((r) => r.status == filter.status).toList();
      }
    }

    // Pagination (giả lập)
    final start = (page - 1) * limit;
    final end = start + limit;
    if (start >= rooms.length) return [];
    if (end > rooms.length) return rooms.sublist(start);
    return rooms.sublist(start, end);
  }

  // Get room by ID
  Future<RoomModel?> getRoomById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final rooms = RoomModel.getMockRooms();
    return rooms.where((r) => r.id == id).firstOrNull;
  }

  // Create room
  Future<RoomModel> createRoom(RoomModel room) async {
    await Future.delayed(const Duration(seconds: 1));

    final newRoom = RoomModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: room.title,
      description: room.description,
      price: room.price,
      area: room.area,
      address: room.address,
      district: room.district,
      ward: room.ward,
      city: room.city,
      roomType: room.roomType,
      status: 'Còn trống',
      images: room.images,
      ownerId: room.ownerId,
      ownerName: room.ownerName,
      ownerPhone: room.ownerPhone,
      ownerEmail: room.ownerEmail,
      amenities: room.amenities,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      views: 0,
      isFeatured: false,
      deposit: room.deposit,
      electricityPrice: room.electricityPrice,
      waterPrice: room.waterPrice,
      internetPrice: room.internetPrice,
    );

    return newRoom;
  }

  // Update room
  Future<RoomModel> updateRoom(String id, RoomModel room) async {
    await Future.delayed(const Duration(seconds: 1));

    return RoomModel(
      id: id,
      title: room.title,
      description: room.description,
      price: room.price,
      area: room.area,
      address: room.address,
      district: room.district,
      ward: room.ward,
      city: room.city,
      roomType: room.roomType,
      status: room.status,
      images: room.images,
      ownerId: room.ownerId,
      ownerName: room.ownerName,
      ownerPhone: room.ownerPhone,
      ownerEmail: room.ownerEmail,
      amenities: room.amenities,
      createdAt: room.createdAt,
      updatedAt: DateTime.now(),
      views: room.views,
      isFeatured: room.isFeatured,
      deposit: room.deposit,
      electricityPrice: room.electricityPrice,
      waterPrice: room.waterPrice,
      internetPrice: room.internetPrice,
    );
  }

  // Delete room
  Future<void> deleteRoom(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Giả lập xóa thành công
  }

  // ============ POST/NEWS APIs ============

  Future<List<PostModel>> getPosts({
    int page = 1,
    int limit = 20,
    String? categoryId,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    var posts = PostModel.getMockPosts();

    if (categoryId != null && categoryId.isNotEmpty) {
      posts = posts.where((p) => p.categoryId == categoryId).toList();
    }

    final start = (page - 1) * limit;
    final end = start + limit;
    if (start >= posts.length) return [];
    if (end > posts.length) return posts.sublist(start);
    return posts.sublist(start, end);
  }

  Future<PostModel?> getPostById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final posts = PostModel.getMockPosts();
    return posts.where((p) => p.id == id).firstOrNull;
  }

  Future<List<CategoryModel>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return CategoryModel.getMockCategories();
  }

  // ============ PACKAGE APIs ============

  Future<List<PackageModel>> getPackages() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return PackageModel.getMockPackages();
  }

  Future<PackageModel?> getPackageById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final packages = PackageModel.getMockPackages();
    return packages.where((p) => p.id == id).firstOrNull;
  }

  Future<TransactionModel> purchasePackage({
    required String packageId,
    required String paymentMethod,
  }) async {
    await Future.delayed(const Duration(seconds: 2));

    final packages = PackageModel.getMockPackages();
    final package = packages.where((p) => p.id == packageId).firstOrNull;

    if (package == null) {
      throw Exception('Gói không tồn tại');
    }

    return TransactionModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      packageId: packageId,
      packageName: package.name,
      amount: package.price,
      status: 'pending',
      paymentMethod: paymentMethod,
      transactionCode: 'TX${DateTime.now().millisecondsSinceEpoch}',
      createdAt: DateTime.now(),
    );
  }

  Future<List<TransactionModel>> getTransactions({
    String? userId,
    int page = 1,
    int limit = 20,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    var transactions = TransactionModel.getMockTransactions();

    if (userId != null) {
      transactions = transactions.where((t) => t.userId == userId).toList();
    }

    return transactions;
  }

  // ============ USER APIs ============

  Future<List<UserModel>> getUsers({
    int page = 1,
    int limit = 20,
    String? role,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    var users = UserModel.getMockUsers();

    if (role != null && role.isNotEmpty) {
      users = users.where((u) => u.role == role).toList();
    }

    return users;
  }

  Future<UserModel?> getUserById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final users = UserModel.getMockUsers();
    return users.where((u) => u.id == id).firstOrNull;
  }

  Future<void> deleteUser(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<UserModel> updateUserRole(String id, String role) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final users = UserModel.getMockUsers();
    final user = users.where((u) => u.id == id).firstOrNull;

    if (user == null) {
      throw Exception('Người dùng không tồn tại');
    }

    return UserModel(
      id: user.id,
      email: user.email,
      fullName: user.fullName,
      phone: user.phone,
      avatar: user.avatar,
      role: role,
      address: user.address,
      createdAt: user.createdAt,
      updatedAt: DateTime.now(),
      isActive: user.isActive,
      balance: user.balance,
    );
  }

  // ============ NOTIFICATION APIs ============

  Future<List<NotificationModel>> getNotifications({
    String? userId,
    bool? isRead,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    var notifications = NotificationModel.getMockNotifications();

    if (userId != null) {
      notifications = notifications.where((n) => n.userId == userId).toList();
    }

    if (isRead != null) {
      notifications = notifications.where((n) => n.isRead == isRead).toList();
    }

    return notifications;
  }

  Future<void> markNotificationAsRead(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> markAllNotificationsAsRead(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  // ============ STATISTICS APIs ============

  Future<Map<String, dynamic>> getStatistics() async {
    await Future.delayed(const Duration(seconds: 1));

    return {
      'totalRooms': 156,
      'availableRooms': 89,
      'rentedRooms': 67,
      'totalUsers': 1234,
      'totalPosts': 45,
      'totalRevenue': 15600000.0,
      'monthlyRevenue': 3200000.0,
      'newUsersThisMonth': 87,
      'newRoomsThisMonth': 23,
    };
  }

  Future<List<Map<String, dynamic>>> getRevenueChart({
    required int months,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    return List.generate(months, (index) {
      return {
        'month': 'T${months - index}',
        'revenue': (2000000 + (index * 300000)).toDouble(),
      };
    });
  }
}