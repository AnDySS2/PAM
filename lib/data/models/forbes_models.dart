// lib/data/models/forbes_models.dart

import 'package:lab_2/domain/entities/forbes_details.dart';

// MODELE care știu să facă fromJson / toJson
// și extind entitățile din Domain

class StatsModel extends Stats {
  StatsModel({
    required super.likes,
    required super.comments,
    required super.shares,
  });

  factory StatsModel.fromJson(Map<String, dynamic> json) {
    return StatsModel(
      likes: json['likes'] ?? 0,
      comments: json['comments'] ?? 0,
      shares: json['shares'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'likes': likes,
    'comments': comments,
    'shares': shares,
  };
}

class ForbesNewsModel extends ForbesNews {
  ForbesNewsModel({
    required super.id,
    required super.title,
    required super.category,
    required super.date,
    required super.publisher,
    required super.publisherVerified,
    required super.image,
    required StatsModel super.stats,
    required super.isBookmarked,
  });

  factory ForbesNewsModel.fromJson(Map<String, dynamic> json) {
    return ForbesNewsModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      category: json['category'] ?? '',
      date: json['date'] ?? '',
      publisher: json['publisher'] ?? '',
      publisherVerified: json['publisher_verified'] ?? false,
      image: json['image'] ?? '',
      stats: StatsModel.fromJson(json['stats'] ?? {}),
      isBookmarked: json['is_bookmarked'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'category': category,
    'date': date,
    'publisher': publisher,
    'publisher_verified': publisherVerified,
    'image': image,
    'stats': (stats as StatsModel).toJson(),
    'is_bookmarked': isBookmarked,
  };
}

class PublisherStatsModel extends PublisherStats {
  PublisherStatsModel({
    required super.newsCount,
    required super.followers,
    required super.following,
  });

  factory PublisherStatsModel.fromJson(Map<String, dynamic> json) {
    return PublisherStatsModel(
      newsCount: json['news_count']?.toString() ?? '',
      followers: json['followers']?.toString() ?? '',
      following: json['following'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'news_count': newsCount,
    'followers': followers,
    'following': following,
  };
}

class PublisherModel extends Publisher {
  PublisherModel({
    required super.username,
    required super.name,
    required super.verified,
    required super.logo,
    required super.bio,
    required PublisherStatsModel super.stats,
    required super.isFollowing,
  });

  factory PublisherModel.fromJson(Map<String, dynamic> json) {
    return PublisherModel(
      username: json['username'] ?? '',
      name: json['name'] ?? '',
      verified: json['verified'] ?? false,
      logo: json['logo'] ?? '',
      bio: json['bio'] ?? '',
      stats: PublisherStatsModel.fromJson(json['stats'] ?? {}),
      isFollowing: json['is_following'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'username': username,
    'name': name,
    'verified': verified,
    'logo': logo,
    'bio': bio,
    'stats': (stats as PublisherStatsModel).toJson(),
    'is_following': isFollowing,
  };
}

class ForbesFiltersModel extends ForbesFilters {
  ForbesFiltersModel({
    required super.sortBy,
    required super.activeSort,
    required super.viewMode,
  });

  factory ForbesFiltersModel.fromJson(Map<String, dynamic> json) {
    return ForbesFiltersModel(
      sortBy: (json['sort_by'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      activeSort: json['active_sort'] ?? '',
      viewMode: json['view_mode'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'sort_by': sortBy,
    'active_sort': activeSort,
    'view_mode': viewMode,
  };
}

class ForbesDetailsModel extends ForbesDetails {
  ForbesDetailsModel({
    required PublisherModel super.publisher,
    required ForbesFiltersModel super.filters,
    required List<ForbesNewsModel> super.news,
  });

  factory ForbesDetailsModel.fromJson(Map<String, dynamic> json) {
    return ForbesDetailsModel(
      publisher: PublisherModel.fromJson(json['publisher'] ?? {}),
      filters: ForbesFiltersModel.fromJson(json['filters'] ?? {}),
      news: (json['news'] as List<dynamic>? ?? [])
          .map((e) => ForbesNewsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'publisher': (publisher as PublisherModel).toJson(),
    'filters': (filters as ForbesFiltersModel).toJson(),
    'news': news
        .map((n) => (n as ForbesNewsModel).toJson())
        .toList(),
  };
}
