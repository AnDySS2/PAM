// lib/data/datasources/forbes_remote_data_source.dart

import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/forbes_models.dart';

abstract class ForbesRemoteDataSource {
  Future<ForbesDetailsModel> getForbesDetails();
}

class ForbesRemoteDataSourceImpl implements ForbesRemoteDataSource {
  final http.Client client;

  ForbesRemoteDataSourceImpl(this.client);

  @override
  Future<ForbesDetailsModel> getForbesDetails() async {
    final url =
    Uri.parse('https://test-api-jlbn.onrender.com/v4/feed/details');

    final response = await client.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonMap =
      json.decode(response.body) as Map<String, dynamic>;
      return ForbesDetailsModel.fromJson(jsonMap);
    } else {
      throw Exception(
          'Failed to load Forbes details: ${response.statusCode}');
    }
  }
}
