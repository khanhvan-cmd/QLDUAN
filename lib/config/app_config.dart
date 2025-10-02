class AppConfig {
  // API Configuration
  static const String baseUrl = 'https://api.mojoin.vn'; // Thay bằng URL API thực tế
  static const String apiVersion = 'v1';
  static const String apiUrl = '$baseUrl/api/$apiVersion';

  // Endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String refreshTokenEndpoint = '/auth/refresh';
  static const String logoutEndpoint = '/auth/logout';

  // Room Endpoints
  static const String roomsEndpoint = '/rooms';
  static const String roomDetailEndpoint = '/rooms';
  static const String createRoomEndpoint = '/rooms/create';
  static const String updateRoomEndpoint = '/rooms/update';
  static const String deleteRoomEndpoint = '/rooms/delete';

  // User Endpoints
  static const String usersEndpoint = '/users';
  static const String userProfileEndpoint = '/users/profile';
  static const String updateProfileEndpoint = '/users/update';

  // Post/News Endpoints
  static const String postsEndpoint = '/posts';
  static const String categoriesEndpoint = '/categories';
  static const String createPostEndpoint = '/posts/create';

  // Package Endpoints
  static const String packagesEndpoint = '/packages';
  static const String purchasePackageEndpoint = '/packages/purchase';
  static const String rechargeEndpoint = '/wallet/recharge';

  // Notification Endpoints
  static const String notificationsEndpoint = '/notifications';
  static const String markReadEndpoint = '/notifications/mark-read';

  // Statistics Endpoints
  static const String statisticsEndpoint = '/statistics';
  static const String reportsEndpoint = '/reports';

  // App Settings
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000;

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user_data';
  static const String roleKey = 'user_role';
  static const String isLoggedInKey = 'is_logged_in';

  // User Roles
  static const String roleAdmin = 'admin';
  static const String roleStaff = 'staff';
  static const String roleUser = 'user';
  static const String roleLandlord = 'landlord';
  static const String roleTenant = 'tenant';

  // App Info
  static const String appName = 'Mojoin';
  static const String appVersion = '1.0.0';
  static const String supportEmail = 'support@mojoin.vn';
  static const String supportPhone = '+84 123 456 789';

  // Image Upload
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const List<String> allowedImageTypes = ['jpg', 'jpeg', 'png', 'gif'];

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;
  static const String phoneRegex = r'^(0|\+84)[0-9]{9}$';
  static const String emailRegex = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
}