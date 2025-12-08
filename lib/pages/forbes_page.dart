// lib/pages/forbes_page.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:lab_2/presentation/controllers/forbes_controller.dart';

class ForbesPage extends StatelessWidget {
  const ForbesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final ForbesController controller = Get.find<ForbesController>();

    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back),
        title: const Text(
          "forbesnews",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: const [
          Icon(Icons.more_vert),
          SizedBox(width: 12),
        ],
      ),
      body: Obx(() {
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

        if (controller.isLoading.value ||
            controller.details.value == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final details = controller.details.value!;
        final publisher = details.publisher;
        final stats = publisher.stats;
        final mainNews = details.news.first;

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ------------ HEADER CU LOGO + STATS -------------
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: width * 0.22,
                    height: width * 0.22,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.black,
                    ),
                    child: const Center(
                      child: Text(
                        "F",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            _Stat(
                              label: "News",
                              value: stats.newsCount,
                            ),
                            _Stat(
                              label: "Followers",
                              value: stats.followers,
                            ),
                            _Stat(
                              label: "Following",
                              value: stats.following.toString(),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding:
                              const EdgeInsets.symmetric(vertical: 12),
                            ),
                            onPressed: () {},
                            child: Text(
                              publisher.isFollowing
                                  ? "Following"
                                  : "Follow",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ------------ NUME + VERIFIED + BIO -------------
              Row(
                children: [
                  Text(
                    publisher.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 4),
                  if (publisher.verified)
                    const Icon(
                      Icons.verified,
                      color: Colors.blue,
                      size: 20,
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                publisher.bio,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 24),

              // ------------ TITLU SECTIUNE + FILTRE -------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "News by Forbes",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Row(
                    children: [
                      DropdownButton<String>(
                        value: details.filters.activeSort,
                        underline: const SizedBox(),
                        items: details.filters.sortBy
                            .map(
                              (s) => DropdownMenuItem<String>(
                            value: s,
                            child: Text("Sort by: $s"),
                          ),
                        )
                            .toList(),
                        onChanged: (_) {
                          // aici poți adăuga logica de sortare în controller
                        },
                      ),
                      const Icon(Icons.grid_view,
                          size: 22, color: Colors.black54),
                      const SizedBox(width: 8),
                      const Icon(Icons.list,
                          size: 22, color: Colors.black54),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),

              TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Search "News"',
                  filled: true,
                  fillColor: const Color(0xFFF5F7FA),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // ------------ CARD PRINCIPAL CU PRIMA ȘTIRE -------------
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FCFE),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const CircleAvatar(
                              radius: 18,
                              backgroundColor: Colors.black,
                              child: Text(
                                "F",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              "${mainNews.publisher}\n${mainNews.date}",
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        const Icon(Icons.more_vert,
                            color: Colors.black54),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      mainNews.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.blue),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        mainNews.category,
                        style: const TextStyle(
                          color: Colors.blue,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: mainNews.image.startsWith('http')
                          ? Image.network(
                        mainNews.image,
                        width: double.infinity,
                        height: 180,
                        fit: BoxFit.cover,
                      )
                          : Image.asset(
                        mainNews.image,
                        width: double.infinity,
                        height: 180,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      }),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
