// lib/domain/repositories/forbes_repository.dart

import '../entities/forbes_details.dart';

abstract class ForbesRepository {
  Future<ForbesDetails> getForbesDetails();
}
