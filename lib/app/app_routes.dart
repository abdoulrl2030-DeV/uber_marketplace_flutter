import 'package:get/get.dart';
import '../modules/auth/ui/login_page.dart';
import '../modules/auth/ui/register_page.dart';
import '../modules/passenger/ui/passenger_home_page.dart';
import '../modules/driver/ui/driver_home_page.dart';

abstract class Routes {
  // Auth routes
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Passenger routes
  static const String passengerHome = '/passenger-home';

  // Driver routes
  static const String driverHome = '/driver-home';

  // Profile routes
  static const String profile = '/profile';
}

abstract class AppRoutes {
  static final pages = [
    // Auth routes
    GetPage(
      name: Routes.login,
      page: () => const LoginPage(),
    ),
    GetPage(
      name: Routes.register,
      page: () => const RegisterPage(),
    ),
    GetPage(
      name: Routes.passengerHome,
      page: () => PassengerHomePage(),
    ),
    GetPage(
      name: Routes.driverHome,
      page: () => DriverHomePage(),
    ),
  ];
}
