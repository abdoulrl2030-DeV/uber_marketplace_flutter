class AppConstants {
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user_data';
  static const String userTypeKey = 'user_type';
  static const String languageKey = 'language';

  // API Endpoints
  static const String authLogin = '/auth/login';
  static const String authRegister = '/auth/register';
  static const String authLogout = '/auth/logout';
  static const String authRefresh = '/auth/refresh';
  static const String userProfile = '/users/profile';
  static const String updateProfile = '/users/profile';

  // Ride Endpoints
  static const String ridesList = '/rides';
  static const String rideCreate = '/rides';
  static const String rideDetail = '/rides/{id}';
  static const String rideCancel = '/rides/{id}/cancel';
  static const String rideRate = '/rides/{id}/rate';

  // Driver Endpoints
  static const String driverOnline = '/drivers/online';
  static const String driverOffline = '/drivers/offline';
  static const String driverLocation = '/drivers/location';
  static const String driverAcceptRide = '/drivers/accept-ride';
  static const String driverCompleteRide = '/drivers/complete-ride';

  // Payment Endpoints
  static const String paymentMethods = '/payments/methods';
  static const String paymentProcess = '/payments/process';
  static const String paymentHistory = '/payments/history';

  // Validation Rules
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 50;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;

  // Timeouts (in seconds)
  static const int connectTimeout = 30;
  static const int receiveTimeout = 30;
  static const int sendTimeout = 30;

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Cache Duration (in minutes)
  static const int userProfileCacheDuration = 60;
  static const int ridesCacheDuration = 5;

  // Push Notification Topics
  static const String driverTopic = 'drivers';
  static const String passengerTopic = 'passengers';
  static const String adminTopic = 'admins';

  // User Types
  static const String userTypePassenger = 'passenger';
  static const String userTypeDriver = 'driver';
  static const String userTypeAdmin = 'admin';

  // Ride Status
  static const String rideStatusPending = 'pending';
  static const String rideStatusAccepted = 'accepted';
  static const String rideStatusInProgress = 'in_progress';
  static const String rideStatusCompleted = 'completed';
  static const String rideStatusCancelled = 'cancelled';

  // Error Messages
  static const String errorNetworkMessage = 'Erro de conexão. Verifique sua internet.';
  static const String errorServerMessage = 'Erro do servidor. Tente novamente.';
  static const String errorUnauthorized = 'Não autorizado. Faça login novamente.';
  static const String errorNotFound = 'Recurso não encontrado.';

  // Success Messages
  static const String successLogin = 'Login realizado com sucesso!';
  static const String successLogout = 'Logout realizado com sucesso!';
  static const String successRideCreated = 'Corrida criada com sucesso!';
  static const String successPayment = 'Pagamento processado com sucesso!';
}
