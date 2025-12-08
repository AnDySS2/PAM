// lib/presentation/controllers/forbes_controller.dart

import 'package:get/get.dart';

import '../../domain/entities/forbes_details.dart';
import '../../domain/usecases/get_forbes_details.dart';

class ForbesController extends GetxController {
  final GetForbesDetails getForbesDetailsUseCase;

  ForbesController(this.getForbesDetailsUseCase);

  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var details = Rxn<ForbesDetails>();

  @override
  void onInit() {
    super.onInit();
    fetchDetails();
  }

  Future<void> fetchDetails() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await getForbesDetailsUseCase();
      details.value = result;
    } catch (e) {
      errorMessage.value = 'Nu s-au putut încărca datele: $e';
    } finally {
      isLoading.value = false;
    }
  }
}
