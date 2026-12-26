import 'package:dio/dio.dart';
import '../Provider/ApiProvider.dart';
import '../Tokens/TokenStorage.dart';

class AllergyService {
  // Authentication for user-specific operations
  static Future<Options> _authOptions() async {
    final token = await TokenStorage.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Please login to manage your personal allergies.');
    }

    return Options(
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );
  }

  // GET: Available allergens (NO LOGIN REQUIRED)
  static Future<List<dynamic>> getAvailableAllergens() async {
    try {
      final response = await ApiProvider.dio.get('/Allergen');

      return List<dynamic>.from(response.data);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?.toString() ??
            e.message ??
            'Failed to load allergens',
      );
    }
  }


  static Future<Map<String, dynamic>> createAllergen({
    required String name,
    String? nameAr,
  }) async {
    try {
      final response = await ApiProvider.dio.post(
        '/Allergen',
        data: {
          'name': name.trim(),
          'nameAr': nameAr,
          'offTag': null,
        },
      );

      return Map<String, dynamic>.from(response.data);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?.toString() ??
            e.message ??
            'Failed to create allergen',
      );
    }
  }


  static Future<List<dynamic>> getAllergies() async {
    final response = await ApiProvider.dio.get(
      '/user-allergies',
      options: await _authOptions(),
    );

    return List<dynamic>.from(response.data);
  }


  static Future<void> addAllergy({
    required int allergenId,
    required String severity,
    required String reaction,
  }) async {
    await ApiProvider.dio.post(
      '/user-allergies',
      data: {
        'allergenId': allergenId,
        'severity': severity.toUpperCase(),
        'reaction': reaction.trim(),
      },
      options: await _authOptions(),
    );
  }

  static Future<void> updateAllergy({
    required int id,
    required String severity,
    required String reaction,
  }) async {
    await ApiProvider.dio.put(
      '/user-allergies/$id',
      data: {
        'severity': severity.toUpperCase(),
        'reaction': reaction.trim(),
      },
      options: await _authOptions(),
    );
  }


  static Future<void> deleteAllergy(int id) async {
    await ApiProvider.dio.delete(
      '/user-allergies/$id',
      options: await _authOptions(),
    );
  }
}