// lib/main.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'pages/home_page.dart';
import 'controllers/news_controller.dart';

// clean architecture Forbes
import 'domain/usecases/get_forbes_details.dart';
import 'domain/repositories/forbes_repository.dart';
import 'data/datasources/forbes_remote_data_source.dart';
import 'data/repositories/forbes_repository_impl.dart';
import 'presentation/controllers/forbes_controller.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "News App",
      initialBinding: BindingsBuilder(() {
        // Controllerul existent pentru Home (JSON local sau hardcodat)
        Get.put(NewsController(), permanent: true);

        // 🔥 Stack Clean Architecture pentru Forbes + API
        final client = http.Client();
        final remote = ForbesRemoteDataSourceImpl(client);
        final ForbesRepository repo = ForbesRepositoryImpl(remote);
        final usecase = GetForbesDetails(repo);
        Get.put(ForbesController(usecase), permanent: true);
      }),
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}
