import 'package:get/get.dart';
import '../data/auth_repository.dart';
import '../domain/user.dart';

class AuthController extends GetxController {
  final AuthRepository authRepository;

  AuthController({required this.authRepository});

  // Observable variables
  final Rx<User?> user = Rx<User?>(null);
  final RxBool isLoading = false.obs;
  final RxBool isAuthenticated = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    checkAuthStatus();
  }

  /// Check if user is authenticated
  Future<void> checkAuthStatus() async {
    try {
      isLoading.value = true;
      final authenticated = await authRepository.isAuthenticated();
      
      if (authenticated) {
        final currentUser = authRepository.getCachedUser();
        if (currentUser != null) {
          user.value = currentUser;
          isAuthenticated.value = true;
        } else {
          final fetchedUser = await authRepository.getCurrentUser();
          user.value = fetchedUser;
          isAuthenticated.value = true;
        }
      } else {
        isAuthenticated.value = false;
        user.value = null;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      isAuthenticated.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Login user
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final loggedUser = await authRepository.login(
        email: email,
        password: password,
      );

      user.value = loggedUser;
      isAuthenticated.value = true;
      return true;
    } catch (e) {
      errorMessage.value = 'Erro ao fazer login: ${e.toString()}';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Register user
  Future<bool> register({
    required String email,
    required String password,
    required String name,
    required String phone,
    required String userType,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final newUser = await authRepository.register(
        email: email,
        password: password,
        name: name,
        phone: phone,
        userType: userType,
      );

      user.value = newUser;
      isAuthenticated.value = true;
      return true;
    } catch (e) {
      errorMessage.value = 'Erro ao registrar: ${e.toString()}';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Update user profile
  Future<bool> updateProfile({
    required String name,
    required String phone,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final updatedUser = await authRepository.updateProfile(
        name: name,
        phone: phone,
      );

      user.value = updatedUser;
      return true;
    } catch (e) {
      errorMessage.value = 'Erro ao atualizar perfil: ${e.toString()}';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Logout user
  Future<void> logout() async {
    try {
      isLoading.value = true;
      await authRepository.logout();
      user.value = null;
      isAuthenticated.value = false;
      errorMessage.value = '';
    } catch (e) {
      errorMessage.value = 'Erro ao fazer logout: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  /// Get current user
  User? getCurrentUser() => user.value;

  /// Check if user is passenger
  bool isPassenger() => user.value?.userType == 'passenger';

  /// Check if user is driver
  bool isDriver() => user.value?.userType == 'driver';
}
