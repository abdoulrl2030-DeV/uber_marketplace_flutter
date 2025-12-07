import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../core/network/dio_client.dart';
import '../core/security/token_manager.dart';
import '../core/security/secure_storage.dart';
import '../core/security/encryption_service.dart';
import '../core/services/location_service.dart';
import '../core/services/permissions_service.dart';
import '../core/services/push_notification_service.dart';
import '../modules/auth/data/auth_api_client.dart';
import '../modules/auth/data/auth_local_datasource.dart';
import '../modules/auth/data/auth_repository.dart';
import '../modules/auth/controllers/auth_controller.dart';
import '../modules/ratings/data/rating_api_client.dart';
import '../modules/ratings/data/rating_local_datasource.dart';
import '../modules/ratings/data/rating_repository.dart';
import '../modules/ratings/controllers/rating_controller.dart';
import '../modules/rides/data/ride_api_client.dart';
import '../modules/rides/controllers/ride_controller.dart';

class AppController extends GetxController {
  static AppController get to => Get.find();

  @override
  void onInit() async {
    super.onInit();
    await _initializeDependencies();
  }

  /// Initialize all dependencies
  Future<void> _initializeDependencies() async {
    // Core Services
    Get.lazyPut(() => EncryptionService());
    Get.lazyPut(() => TokenManager());
    Get.lazyPut(() => SecureStorage());

    // Network
    final dioClient = DioClient();
    Get.lazyPut(() => dioClient);

    // Auth
    Get.lazyPut(
      () => AuthApiClient(dio: Get.find<DioClient>()._dio),
    );
    Get.lazyPut(() => AuthLocalDataSource());
    Get.lazyPut(
      () => AuthRepository(
        apiClient: Get.find<AuthApiClient>(),
        localDataSource: Get.find<AuthLocalDataSource>(),
        tokenManager: Get.find<TokenManager>(),
      ),
    );
    Get.put(AuthController(authRepository: Get.find<AuthRepository>()));

    // Ratings
    Get.lazyPut(() => RatingApiClient());
    Get.lazyPut(() => RatingLocalDataSource());
    Get.lazyPut(
      () => RatingRepository(
        apiClient: Get.find<RatingApiClient>(),
        localDataSource: Get.find<RatingLocalDataSource>(),
      ),
    );
    Get.put(RatingController(repository: Get.find<RatingRepository>()));

    // Rides
    Get.lazyPut(() => RideApiClient());
    Get.put(RideController(apiClient: Get.find<RideApiClient>()));

    // Services
    Get.lazyPut(() => LocationService);
    Get.lazyPut(() => PermissionsService);

    // Initialize push notifications
    await PushNotificationService.initialize();
  }
}
