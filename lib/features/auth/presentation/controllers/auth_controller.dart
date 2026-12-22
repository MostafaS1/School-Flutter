import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:flutter_school_app/core/network/api_client.dart';
import 'package:flutter_school_app/core/routes/app_routes.dart';

class AuthController extends GetxController {
  // أي صفحة تنادي AuthController.to
  static AuthController get to => Get.isRegistered<AuthController>()
      ? Get.find<AuthController>()
      : Get.put(AuthController());

  final isLoading = false.obs;

  // ---------- تسجيل حساب ----------
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    if (isLoading.value) return;
    isLoading.value = true;

    var created = false;
    try {
      // الباك بيستنى الحقل باسم passwordHash وبيعمل له hash بنفسه
      await ApiClient.dio.post('/users', data: {
        'name': name,
        'email': email,
        'passwordHash': password,
      });
      created = true;

      await _login(email, password); // دخول تلقائي بعد التسجيل
      Get.offAllNamed(AppRoutes.home);
    } on DioException catch (e) {
      if (created) {
        Get.snackbar('Account created', 'Please log in.');
        Get.offAllNamed(AppRoutes.login);
      } else {
        _showError(e, fallback: 'Registration failed. Please try again.');
      }
    } finally {
      isLoading.value = false;
    }
  }

  // ---------- تسجيل دخول ----------
  Future<void> login({required String email, required String password}) async {
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      await _login(email, password);
      Get.offAllNamed(AppRoutes.home);
    } on DioException catch (e) {
      _showError(e,
          fallback: 'Login failed. Please try again.',
          unauthorized: 'Wrong email or password.');
    } finally {
      isLoading.value = false;
    }
  }

  // ---------- تسجيل خروج ----------
  Future<void> logout() async {
    await ApiClient.clearToken();
    Get.offAllNamed(AppRoutes.login);
  }

  // ---------- دوال مساعدة ----------
  Future<void> _login(String email, String password) async {
    final response = await ApiClient.dio.post('/auth/login', data: {
      'email': email,
      'password': password,
    });
    await ApiClient.saveToken(response.data['token'] as String);
  }

  void _showError(DioException e,
      {required String fallback, String? unauthorized}) {
    if (kDebugMode) {
      debugPrint('API ERROR ${e.requestOptions.uri} '
          '[${e.response?.statusCode}] ${e.response?.data} | ${e.message}');
    }

    String message = fallback;
    final status = e.response?.statusCode;

    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.connectionError) {
      message = 'Cannot reach the server. Check the API address.';
    } else if (status == 401 && unauthorized != null) {
      message = unauthorized;
    } else if (status == 500) {
      // الباك مفيش فيه فحص للإيميل المكرر، فالـdatabase هي اللي بترفض
      message = 'Could not create the account. The email may already exist.';
    }

    Get.snackbar('Error', message);
  }
}