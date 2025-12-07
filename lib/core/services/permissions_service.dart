import 'package:permission_handler/permission_handler.dart';

class PermissionsService {
  /// Request location permission
  static Future<bool> requestLocationPermission() async {
    final status = await Permission.location.request();
    return status.isGranted;
  }

  /// Request camera permission
  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  /// Request microphone permission
  static Future<bool> requestMicrophonePermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  /// Request photo library permission
  static Future<bool> requestPhotoLibraryPermission() async {
    final status = await Permission.photos.request();
    return status.isGranted;
  }

  /// Request all ride-related permissions
  static Future<bool> requestRidePermissions() async {
    final statuses = await [
      Permission.location,
      Permission.camera,
      Permission.microphone,
    ].request();

    return statuses[Permission.location]?.isGranted ?? false;
  }

  /// Check permission status
  static Future<bool> checkPermissionStatus(Permission permission) async {
    final status = await permission.status;
    return status.isGranted;
  }

  /// Open app settings
  static Future<bool> openAppSettings() {
    return openAppSettings();
  }

  /// Check and request location
  static Future<bool> checkAndRequestLocation() async {
    final permission = Permission.location;
    final status = await permission.status;

    if (status.isDenied) {
      return requestLocationPermission();
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
      return false;
    }
    return status.isGranted;
  }
}
