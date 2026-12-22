import 'dart:convert';
import 'package:flutter_school_app/core/network/api_client.dart';
import '../models/product_model.dart';
import '../models/scan_history_model.dart';

class HomeRepository {
  // GET /api/v1/history
  Future<List<ScanHistoryModel>> getHistory() async {
    final res = await ApiClient.dio.get('/api/v1/history');
    final List list = res.data;
    return list.map((e) => ScanHistoryModel.fromJson(e)).toList();
  }

  // GET /api/v1/products/{barcode}
  Future<ProductModel> getProduct(String barcode) async {
    final res = await ApiClient.dio.get('/api/v1/products/$barcode');
    return ProductModel.fromJson(res.data);
  }

  // GET /users/{id}  (الـid جوه التوكن)
  Future<String> getUserName() async {
    final token = await ApiClient.getToken();
    final payload = token!.split('.')[1];
    final json = utf8.decode(base64Url.decode(base64Url.normalize(payload)));
    final id = jsonDecode(json)['sub'];
    final res = await ApiClient.dio.get('/users/$id');
    return res.data['name'];
  }
}