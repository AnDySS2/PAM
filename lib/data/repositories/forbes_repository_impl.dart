// lib/data/repositories/forbes_repository_impl.dart

import 'package:lab_2/domain/entities/forbes_details.dart';
import 'package:lab_2/domain/repositories/forbes_repository.dart';

import '../datasources/forbes_remote_data_source.dart';

class ForbesRepositoryImpl implements ForbesRepository {
  final ForbesRemoteDataSource remoteDataSource;

  ForbesRepositoryImpl(this.remoteDataSource);

  @override
  Future<ForbesDetails> getForbesDetails() async {
    final model = await remoteDataSource.getForbesDetails();
    return model; // model extinde ForbesDetails
  }
}
