import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthController extends GetxController {
  final _isLoggedIn = false.obs;
  final _isLoading = false.obs;
  final storage = const FlutterSecureStorage();

  bool get isLoggedIn => _isLoggedIn.value;
  bool get isLoading => _isLoading.value;

  Future<void> login(String email, String password) async {
    _isLoading.value = true;
    // TODO: Implement API login
    await Future.delayed(const Duration(seconds: 1));
    _isLoggedIn.value = true;
    _isLoading.value = false;
    Get.offAllNamed('/scanner');
  }

  Future<void> logout() async {
    _isLoggedIn.value = false;
    Get.offAllNamed('/');
  }
}