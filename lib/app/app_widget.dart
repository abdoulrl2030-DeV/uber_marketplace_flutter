import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app_controller.dart';
import 'app_routes.dart';
import '../shared/themes/app_theme.dart';
import '../modules/auth/controllers/auth_controller.dart';

class AppWidget extends StatefulWidget {
  const AppWidget({Key? key}) : super(key: key);

  @override
  State<AppWidget> createState() => _AppWidgetState();
}

class _AppWidgetState extends State<AppWidget> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Initialize GetStorage
    await GetStorage.init();
    
    // Initialize dependencies
    Get.put(AppController());
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AppController>(
      builder: (controller) {
        return GetMaterialApp(
          title: 'Uber Marketplace',
          theme: AppTheme.lightTheme,
          debugShowCheckedModeBanner: false,
          initialRoute: _getInitialRoute(),
          getPages: AppRoutes.pages,
          defaultTransition: Transition.fadeIn,
          transitionDuration: const Duration(milliseconds: 300),
          smartManagement: SmartManagement.full,
        );
      },
    );
  }

  String _getInitialRoute() {
    // Check auth status
    final authController = Get.find<AuthController>();
    
    if (authController.isAuthenticated.value) {
      if (authController.isPassenger()) {
        return Routes.passengerHome;
      } else if (authController.isDriver()) {
        return Routes.driverHome;
      }
    }
    
    return Routes.login;
  }
}
