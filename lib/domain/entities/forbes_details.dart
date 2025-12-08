// lib/domain/entities/forbes_details.dart

class Stats {
  final int likes;
  final int comments;
  final int shares;

  Stats({
    required this.likes,
    required this.comments,
    required this.shares,
  });
}

class ForbesNews {
  final int id;
  final String title;
  final String category;
  final String date;
  final String publisher;
  final bool publisherVerified;
  final String image;
  final Stats stats;
  final bool isBookmarked;

  ForbesNews({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.publisher,
    required this.publisherVerified,
    required this.image,
    required this.stats,
    required this.isBookmarked,
  });
}

class PublisherStats {
  final String newsCount;
  final String followers;
  final int following;

  PublisherStats({
    required this.newsCount,
    required this.followers,
    required this.following,
  });
}

class Publisher {
  final String username;
  final String name;
  final bool verified;
  final String logo;
  final String bio;
  final PublisherStats stats;
  final bool isFollowing;

  Publisher({
    required this.username,
    required this.name,
    required this.verified,
    required this.logo,
    required this.bio,
    required this.stats,
    required this.isFollowing,
  });
}

class ForbesFilters {
  final List<String> sortBy;
  final String activeSort;
  final String viewMode;

  ForbesFilters({
    required this.sortBy,
    required this.activeSort,
    required this.viewMode,
  });
}

class ForbesDetails {
  final Publisher publisher;
  final ForbesFilters filters;
  final List<ForbesNews> news;

  ForbesDetails({
    required this.publisher,
    required this.filters,
    required this.news,
  });
}
