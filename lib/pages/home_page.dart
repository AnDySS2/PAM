import 'package:flutter/material.dart';
import '../widgets/top_bar.dart';
import '../widgets/trending_card.dart';
import '../widgets/recommendation_card.dart';
import '../widgets/section_header.dart';
import 'forbes_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height;
    final w = size.width;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: w * 0.05, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TopBar(),
              SizedBox(height: h * 0.03),
              const Text(
                "Welcome back, Tyler!",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF191919)),
              ),
              const SizedBox(height: 6),
              const Text(
                "Discover a world of news that matters to you",
                style: TextStyle(fontSize: 16, color: Color(0xFF999999)),
              ),
              SizedBox(height: h * 0.03),

              const SectionHeader(title: "Trending news", action: "See all"),
              SizedBox(height: h * 0.02),
              SizedBox(
                height: h * 0.32,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    TrendingCard(
                      tag: "Environment",
                      image: "assets/cards/treding1.jpg",
                      title: "Global Summit on Climate Change: Historic Agreement Reached",
                      source: "BBC News",
                      date: "Jun 9, 2023",
                      tagColor: Color(0xFF2ABAFF),
                    ),
                    TrendingCard(
                      tag: "Technology",
                      image: "assets/cards/treding2.jpg",
                      title: "Tech Giant Unveils Revolutionary AI-powered Device",
                      source: "The NYT",
                      date: "Jun 10, 2023",
                      tagColor: Color(0xFF0094FF),
                    ),
                  ],
                ),
              ),
              SizedBox(height: h * 0.04),

              const SectionHeader(title: "Recommendation", action: ""),
              SizedBox(height: h * 0.04),
              RecommendationCard(
                logo: "assets/logos/forbeslogo.jpg",

                source: "Forbes",
                verified: true,
                date: "Jun 11, 2023",
                title: "Tech Startup Secures \$50 Million Funding for Expansion",
                tag: "Business",
                image: "assets/cards/forbes.jpg",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ForbesPage()),
                  );
                },
              ),
              RecommendationCard(
                logo: "assets/logos/forbeslogo.jpg",
                source: "Forbes",
                verified: true,
                date: "Jun 12, 2023",
                title: "Star Athlete Breaks World Record in Olympic Event",
                tag: "Sport",
                image: "assets/cards/recomandation.jpg",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
