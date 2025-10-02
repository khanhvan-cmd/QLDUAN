import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final String? id;
  final String? email;
  final String? fullName;
  final String? phone;
  final String? avatar;
  final String? role;
  final String? address;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool? isActive;
  final double? balance;

  UserModel({
    this.id,
    this.email,
    this.fullName,
    this.phone,
    this.avatar,
    this.role,
    this.address,
    this.createdAt,
    this.updatedAt,
    this.isActive,
    this.balance,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  // Mock data for testing
  static List<UserModel> getMockUsers() {
    return [
      UserModel(
        id: '1',
        email: 'admin@mojoin.vn',
        fullName: 'Nguyễn Văn Admin',
        phone: '0901234567',
        avatar: 'https://i.pravatar.cc/150?img=1',
        role: 'admin',
        address: 'Quận 1, TP.HCM',
        createdAt: DateTime.now().subtract(Duration(days: 365)),
        updatedAt: DateTime.now(),
        isActive: true,
        balance: 1000000,
      ),
      UserModel(
        id: '2',
        email: 'staff@mojoin.vn',
        fullName: 'Trần Thị Staff',
        phone: '0902345678',
        avatar: 'https://i.pravatar.cc/150?img=2',
        role: 'staff',
        address: 'Quận 3, TP.HCM',
        createdAt: DateTime.now().subtract(Duration(days: 180)),
        updatedAt: DateTime.now(),
        isActive: true,
        balance: 500000,
      ),
      UserModel(
        id: '3',
        email: 'user1@gmail.com',
        fullName: 'Lê Văn User',
        phone: '0903456789',
        avatar: 'https://i.pravatar.cc/150?img=3',
        role: 'user',
        address: 'Quận Bình Thạnh, TP.HCM',
        createdAt: DateTime.now().subtract(Duration(days: 90)),
        updatedAt: DateTime.now(),
        isActive: true,
        balance: 200000,
      ),
      UserModel(
        id: '4',
        email: 'landlord@gmail.com',
        fullName: 'Phạm Thị Chủ Trọ',
        phone: '0904567890',
        avatar: 'https://i.pravatar.cc/150?img=4',
        role: 'landlord',
        address: 'Quận Gò Vấp, TP.HCM',
        createdAt: DateTime.now().subtract(Duration(days: 200)),
        updatedAt: DateTime.now(),
        isActive: true,
        balance: 5000000,
      ),
      UserModel(
        id: '5',
        email: 'tenant@gmail.com',
        fullName: 'Hoàng Văn Thuê',
        phone: '0905678901',
        avatar: 'https://i.pravatar.cc/150?img=5',
        role: 'tenant',
        address: 'Quận 7, TP.HCM',
        createdAt: DateTime.now().subtract(Duration(days: 30)),
        updatedAt: DateTime.now(),
        isActive: true,
        balance: 0,
      ),
    ];
  }

  static UserModel getMockAdmin() {
    return UserModel(
      id: '1',
      email: 'admin@mojoin.vn',
      fullName: 'Nguyễn Văn Admin',
      phone: '0901234567',
      avatar: 'https://i.pravatar.cc/150?img=1',
      role: 'admin',
      address: 'Quận 1, TP.HCM',
      createdAt: DateTime.now().subtract(Duration(days: 365)),
      updatedAt: DateTime.now(),
      isActive: true,
      balance: 1000000,
    );
  }
}

// Login Request Model
@JsonSerializable()
class LoginRequest {
  final String email;
  final String password;

  LoginRequest({
    required this.email,
    required this.password,
  });

  factory LoginRequest.fromJson(Map<String, dynamic> json) => _$LoginRequestFromJson(json);
  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

// Login Response Model
@JsonSerializable()
class LoginResponse {
  final String? token;
  final String? refreshToken;
  final UserModel? user;

  LoginResponse({
    this.token,
    this.refreshToken,
    this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => _$LoginResponseFromJson(json);
  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}

// Register Request Model
@JsonSerializable()
class RegisterRequest {
  final String email;
  final String password;
  final String fullName;
  final String phone;
  final String? address;

  RegisterRequest({
    required this.email,
    required this.password,
    required this.fullName,
    required this.phone,
    this.address,
  });

  factory RegisterRequest.fromJson(Map<String, dynamic> json) => _$RegisterRequestFromJson(json);
  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}