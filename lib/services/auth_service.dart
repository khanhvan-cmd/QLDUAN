import '../models/user_model.dart';
import 'storage_service.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final _storage = StorageService();

  // Mock Login - Dùng dữ liệu giả
  Future<LoginResponse> login(String email, String password) async {
    // Giả lập delay API
    await Future.delayed(const Duration(seconds: 1));

    // Kiểm tra thông tin đăng nhập (dữ liệu giả)
    final mockUsers = UserModel.getMockUsers();

    // Tìm user với email khớp
    final user = mockUsers.firstWhere(
          (u) => u.email == email,
      orElse: () => throw Exception('Email hoặc mật khẩu không đúng'),
    );

    // Trong thực tế, cần kiểm tra password. Ở đây chỉ demo nên bỏ qua
    // Chỉ cần đăng nhập với email đúng, password bất kỳ
    if (password.isEmpty || password.length < 6) {
      throw Exception('Mật khẩu phải có ít nhất 6 ký tự');
    }

    // Tạo fake token
    final token = 'fake_token_${user.id}_${DateTime.now().millisecondsSinceEpoch}';
    final refreshToken = 'fake_refresh_token_${user.id}_${DateTime.now().millisecondsSinceEpoch}';

    // Lưu thông tin vào storage
    await _storage.saveToken(token);
    await _storage.saveRefreshToken(refreshToken);
    await _storage.saveUser(user);
    await _storage.saveUserRole(user.role ?? 'user');
    await _storage.setLoggedIn(true);

    return LoginResponse(
      token: token,
      refreshToken: refreshToken,
      user: user,
    );
  }

  // Mock Register
  Future<UserModel> register(RegisterRequest request) async {
    await Future.delayed(const Duration(seconds: 1));

    // Kiểm tra email đã tồn tại
    final mockUsers = UserModel.getMockUsers();
    final existingUser = mockUsers.where((u) => u.email == request.email).firstOrNull;

    if (existingUser != null) {
      throw Exception('Email đã được sử dụng');
    }

    // Tạo user mới (giả lập)
    final newUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: request.email,
      fullName: request.fullName,
      phone: request.phone,
      address: request.address,
      role: 'user',
      avatar: 'https://i.pravatar.cc/150?img=${DateTime.now().millisecond % 70}',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      isActive: true,
      balance: 0,
    );

    return newUser;
  }

  // Logout
  Future<void> logout() async {
    await _storage.clearAll();
  }

  // Get current user
  Future<UserModel?> getCurrentUser() async {
    return await _storage.getUser();
  }

  // Check if logged in
  Future<bool> isLoggedIn() async {
    return await _storage.isLoggedIn();
  }

  // Update profile
  Future<UserModel> updateProfile({
    required String userId,
    String? fullName,
    String? phone,
    String? address,
    String? avatar,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    final currentUser = await getCurrentUser();
    if (currentUser == null) {
      throw Exception('Người dùng chưa đăng nhập');
    }

    final updatedUser = UserModel(
      id: currentUser.id,
      email: currentUser.email,
      fullName: fullName ?? currentUser.fullName,
      phone: phone ?? currentUser.phone,
      address: address ?? currentUser.address,
      avatar: avatar ?? currentUser.avatar,
      role: currentUser.role,
      createdAt: currentUser.createdAt,
      updatedAt: DateTime.now(),
      isActive: currentUser.isActive,
      balance: currentUser.balance,
    );

    await _storage.saveUser(updatedUser);
    return updatedUser;
  }

  // Change password
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    if (newPassword.length < 6) {
      throw Exception('Mật khẩu mới phải có ít nhất 6 ký tự');
    }

    // Giả lập thành công
    // Trong thực tế cần gọi API để đổi mật khẩu
  }

  // Forgot password
  Future<void> forgotPassword(String email) async {
    await Future.delayed(const Duration(seconds: 1));

    final mockUsers = UserModel.getMockUsers();
    final user = mockUsers.where((u) => u.email == email).firstOrNull;

    if (user == null) {
      throw Exception('Email không tồn tại trong hệ thống');
    }

    // Giả lập gửi email reset password
  }

  // Verify token
  Future<bool> verifyToken() async {
    final token = await _storage.getToken();
    return token != null && token.isNotEmpty;
  }

  // Refresh token
  Future<String?> refreshAccessToken() async {
    final refreshToken = await _storage.getRefreshToken();
    if (refreshToken == null) {
      return null;
    }

    await Future.delayed(const Duration(milliseconds: 500));

    // Giả lập tạo token mới
    final newToken = 'new_fake_token_${DateTime.now().millisecondsSinceEpoch}';
    await _storage.saveToken(newToken);

    return newToken;
  }
}