import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DriverHomeController extends GetxController {
  final RxBool isOnline = false.obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() {
    // Load driver home data
  }

  void toggleOnlineStatus() {
    isOnline.toggle();
  }
}
