// lib/domain/usecases/get_forbes_details.dart

import '../entities/forbes_details.dart';
import '../repositories/forbes_repository.dart';

class GetForbesDetails {
  final ForbesRepository repository;

  GetForbesDetails(this.repository);

  Future<ForbesDetails> call() async {
    return await repository.getForbesDetails();
  }
}
