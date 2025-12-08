import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../models/app_models.dart';

class NewsController extends GetxController {
  var isLoading = true.obs;
  var appData = Rxn<AppData>();
  var errorMessage = ''.obs; // <-- nou

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // 1) Încarcă fișierul din assets
      final String jsonString =
      await rootBundle.loadString('assets/app_data.json');

      // 2) Parsează JSON-ul
      final Map<String, dynamic> decoded = json.decode(jsonString);

      // 3) Mapează în model
      appData.value = AppData.fromJson(decoded);
    } catch (e, st) {
      // Dacă ceva crapă, vedem direct în UI și în consolă
      errorMessage.value = 'Eroare la încărcarea datelor: $e';
      // ignore: avoid_print
      print('Eroare la încărcarea app_data.json: $e');
      print(st);
    } finally {
      isLoading.value = false;
    }
  }

  List<TrendingNews> get trending =>
      appData.value?.trendingNews ?? [];

  List<Recommendation> get recommendations =>
      appData.value?.recommendations ?? [];

  ForbesDetails? get forbes => appData.value?.forbesDetails;
}
