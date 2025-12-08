import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../widgets/top_bar.dart';
import '../widgets/trending_card.dart';
import '../widgets/recommendation_card.dart';
import '../widgets/section_header.dart';
import 'forbes_page.dart';
import '../controllers/news_controller.dart';
import '../models/app_models.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Color _categoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'environment':
        return const Color(0xFF2ABAFF);
      case 'technology':
        return const Color(0xFF0094FF);
      case 'finance':
        return const Color(0xFF00C853);
      case 'business':
        return const Color(0xFF2962FF);
      case 'sport':
      case 'sports':
        return const Color(0xFFFF6D00);
      default:
        return const Color(0xFF607D8B);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height;
    final w = size.width;

    final NewsController controller = Get.find<NewsController>();

    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          // 1) Dacă e eroare → o afișăm direct
          if (controller.errorMessage.value.isNotEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  controller.errorMessage.value,
                  style: const TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          // 2) Dacă înca încarcă și nu avem date
          if (controller.isLoading.value &&
              controller.appData.value == null) {
            return const Center(child: CircularProgressIndicator());
          }

          // 3) Dacă nu avem date dar nici eroare (fallback)
          if (controller.appData.value == null) {
            return const Center(
              child: Text('Nu s-au putut încărca datele din JSON.'),
            );
          }

          // 4) Avem date → UI normal
          final AppData data = controller.appData.value!;

          return SingleChildScrollView(
            padding:
            EdgeInsets.symmetric(horizontal: w * 0.05, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TopBar(),
                SizedBox(height: h * 0.03),

                Text(
                  "Welcome back, ${data.user.name}!",
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF191919),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  data.user.subtitle,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF999999),
                  ),
                ),
                SizedBox(height: h * 0.03),

                const SectionHeader(
                    title: "Trending news", action: "See all"),
                SizedBox(height: h * 0.02),

                SizedBox(
                  height: h * 0.32,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: data.trendingNews.length,
                    itemBuilder: (context, index) {
                      final item = data.trendingNews[index];
                      return TrendingCard(
                        tag: item.category,
                        image: item.image,
                        title: item.title,
                        source: item.publisher,
                        date: item.date,
                        tagColor: _categoryColor(item.category),
                      );
                    },
                  ),
                ),
                SizedBox(height: h * 0.04),

                const SectionHeader(
                    title: "Recommendation", action: ""),
                SizedBox(height: h * 0.04),

                Column(
                  children: data.recommendations.map((rec) {
                    return RecommendationCard(
                      logo: rec.publisherIcon,
                      source: rec.publisher,
                      verified: rec.publisherVerified,
                      date: rec.date,
                      title: rec.title,
                      tag: rec.category,
                      image: rec.image,
                      onTap: rec.publisher.toLowerCase() == 'forbes'
                          ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ForbesPage(),
                          ),
                        );
                      }
                          : null,
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
