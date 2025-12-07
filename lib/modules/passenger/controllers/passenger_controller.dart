import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PassengerHomeController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() {
    // Load passenger home data
  }
}
