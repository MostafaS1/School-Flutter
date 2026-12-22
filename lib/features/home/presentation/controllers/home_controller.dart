import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:flutter_school_app/features/home/data/models/scan_history_model.dart';
import 'package:flutter_school_app/features/home/data/repositories/home_repository.dart';

class HomeController extends GetxController {
  final _repo = HomeRepository();

  final userName = ''.obs;
  final history = <ScanHistoryModel>[].obs;
  final isLoading = false.obs;
  final isSearching = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    isLoading.value = true;
    try {
      userName.value = await _repo.getUserName();
      history.value = await _repo.getHistory();
    } on DioException catch (e) {
      Get.snackbar('Error', 'Could not load data (${e.response?.statusCode ?? 'no connection'})');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> searchByBarcode(String barcode) async {
    if (barcode.trim().isEmpty || isSearching.value) return;
    isSearching.value = true;
    try {
      final product = await _repo.getProduct(barcode.trim());
      // TODO: افتح صفحة تفاصيل المنتج وابعتلها product
      Get.snackbar('Found', product.name ?? product.barcode);
      history.value = await _repo.getHistory(); // الباك سجّل المسح، فحدّث القايمة
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        Get.snackbar('Not found', 'No product with this barcode');
      } else {
        Get.snackbar('Error', 'Something went wrong');
      }
    } finally {
      isSearching.value = false;
    }
  }
}