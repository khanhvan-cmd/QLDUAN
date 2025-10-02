import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF2196F3);
  static const Color primaryDark = Color(0xFF1976D2);
  static const Color primaryLight = Color(0xFF64B5F6);

  // Accent Colors
  static const Color accent = Color(0xFFFF9800);
  static const Color accentDark = Color(0xFFF57C00);
  static const Color accentLight = Color(0xFFFFB74D);

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color greyLight = Color(0xFFE0E0E0);
  static const Color greyDark = Color(0xFF424242);

  // Background Colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color cardBackground = Color(0xFFFFFFFF);

  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
}

class AppSizes {
  // Padding & Margin
  static const double paddingXSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Border Radius
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
  static const double radiusXLarge = 16.0;
  static const double radiusCircle = 999.0;

  // Icon Sizes
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  static const double iconXLarge = 48.0;

  // Font Sizes
  static const double fontSmall = 12.0;
  static const double fontMedium = 14.0;
  static const double fontLarge = 16.0;
  static const double fontXLarge = 20.0;
  static const double fontTitle = 24.0;
  static const double fontHeader = 32.0;

  // Button Sizes
  static const double buttonHeight = 48.0;
  static const double buttonHeightSmall = 36.0;
  static const double buttonHeightLarge = 56.0;

  // Card Sizes
  static const double cardElevation = 2.0;
  static const double cardElevationHover = 4.0;
}

class AppStrings {
  // App
  static const String appName = 'Mojoin';
  static const String appSlogan = 'Quản lý nhà trọ thông minh';

  // Auth
  static const String login = 'Đăng nhập';
  static const String register = 'Đăng ký';
  static const String logout = 'Đăng xuất';
  static const String email = 'Email';
  static const String password = 'Mật khẩu';
  static const String confirmPassword = 'Xác nhận mật khẩu';
  static const String forgotPassword = 'Quên mật khẩu?';
  static const String rememberMe = 'Ghi nhớ đăng nhập';
  static const String dontHaveAccount = 'Chưa có tài khoản?';
  static const String alreadyHaveAccount = 'Đã có tài khoản?';

  // Navigation
  static const String home = 'Trang chủ';
  static const String rooms = 'Phòng trọ';
  static const String posts = 'Tin tức';
  static const String profile = 'Tài khoản';
  static const String admin = 'Quản trị';

  // Admin Menu
  static const String dashboard = 'Tổng quan';
  static const String userManagement = 'Quản lý người dùng';
  static const String staffManagement = 'Quản lý nhân viên';
  static const String roomManagement = 'Quản lý phòng trọ';
  static const String postManagement = 'Quản lý tin tức';
  static const String packageManagement = 'Quản lý gói tin';
  static const String notificationManagement = 'Quản lý thông báo';
  static const String statistics = 'Thống kê';
  static const String reports = 'Báo cáo';

  // Room
  static const String roomList = 'Danh sách phòng';
  static const String roomDetail = 'Chi tiết phòng';
  static const String roomPrice = 'Giá phòng';
  static const String roomArea = 'Diện tích';
  static const String roomAddress = 'Địa chỉ';
  static const String roomStatus = 'Trạng thái';
  static const String roomAvailable = 'Còn trống';
  static const String roomRented = 'Đã cho thuê';
  static const String roomDeposit = 'Đặt cọc';

  // Filter
  static const String filter = 'Lọc';
  static const String filterByPrice = 'Lọc theo giá';
  static const String filterByDistrict = 'Lọc theo quận';
  static const String filterByRoomType = 'Lọc theo loại phòng';
  static const String priceRange = 'Khoảng giá';
  static const String district = 'Quận/Huyện';
  static const String roomType = 'Loại phòng';

  // Actions
  static const String save = 'Lưu';
  static const String cancel = 'Hủy';
  static const String delete = 'Xóa';
  static const String edit = 'Sửa';
  static const String add = 'Thêm';
  static const String search = 'Tìm kiếm';
  static const String viewDetail = 'Xem chi tiết';
  static const String contact = 'Liên hệ';
  static const String rent = 'Thuê phòng';

  // Validation
  static const String requiredField = 'Trường này là bắt buộc';
  static const String invalidEmail = 'Email không hợp lệ';
  static const String invalidPhone = 'Số điện thoại không hợp lệ';
  static const String passwordTooShort = 'Mật khẩu quá ngắn (tối thiểu 6 ký tự)';
  static const String passwordNotMatch = 'Mật khẩu không khớp';

  // Messages
  static const String loginSuccess = 'Đăng nhập thành công';
  static const String loginFailed = 'Đăng nhập thất bại';
  static const String registerSuccess = 'Đăng ký thành công';
  static const String registerFailed = 'Đăng ký thất bại';
  static const String updateSuccess = 'Cập nhật thành công';
  static const String updateFailed = 'Cập nhật thất bại';
  static const String deleteSuccess = 'Xóa thành công';
  static const String deleteFailed = 'Xóa thất bại';
  static const String noData = 'Không có dữ liệu';
  static const String loading = 'Đang tải...';
  static const String error = 'Đã có lỗi xảy ra';
  static const String networkError = 'Lỗi kết nối mạng';
}

class AppImages {
  static const String logo = 'assets/images/logo.png';
  static const String placeholder = 'assets/images/placeholder.png';
  static const String emptyRoom = 'assets/images/empty_room.png';
  static const String noData = 'assets/images/no_data.png';
}

class RoomTypes {
  static const String all = 'Tất cả';
  static const String studio = 'Phòng studio';
  static const String apartment = 'Căn hộ';
  static const String house = 'Nhà nguyên căn';
  static const String dormitory = 'Ký túc xá';
  static const String shared = 'Phòng ở ghép';
}

class Districts {
  static const List<String> hcmDistricts = [
    'Quận 1', 'Quận 2', 'Quận 3', 'Quận 4', 'Quận 5',
    'Quận 6', 'Quận 7', 'Quận 8', 'Quận 9', 'Quận 10',
    'Quận 11', 'Quận 12', 'Bình Thạnh', 'Gò Vấp', 'Phú Nhuận',
    'Tân Bình', 'Tân Phú', 'Bình Tân', 'Thủ Đức'
  ];
}