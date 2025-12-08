import 'package:flutter/material.dart';

class UserModel {
  final String name;
  final String profileImage;
  final int notificationCount;
  final String subtitle;

  UserModel({
    required this.name,
    required this.profileImage,
    required this.notificationCount,
    required this.subtitle,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? '',
      profileImage: json['profile_image'] ?? '',
      notificationCount: (json['notification_count'] ?? 0) is int
          ? json['notification_count']
          : int.tryParse(json['notification_count']?.toString() ?? '0') ?? 0,
      subtitle: json['subtitle'] ?? '',
    );
  }
}

class TrendingNews {
  final int id;
  final String category;
  final String title;
  final String publisher;
  final String publisherIcon;
  final String image;
  final String date;
  final bool isVerified;

  TrendingNews({
    required this.id,
    required this.category,
    required this.title,
    required this.publisher,
    required this.publisherIcon,
    required this.image,
    required this.date,
    required this.isVerified,
  });

  factory TrendingNews.fromJson(Map<String, dynamic> json) {
    return TrendingNews(
      id: json['id'] ?? 0,
      category: json['category'] ?? '',
      title: json['title'] ?? '',
      publisher: json['publisher'] ?? '',
      publisherIcon: json['publisher_icon'] ?? '',
      image: json['image'] ?? '',
      date: json['date'] ?? '',
      isVerified: json['is_verified'] ?? false,
    );
  }
}

class Stats {
  final int likes;
  final int comments;
  final int shares;

  Stats({
    required this.likes,
    required this.comments,
    required this.shares,
  });

  factory Stats.fromJson(Map<String, dynamic> json) {
    return Stats(
      likes: json['likes'] ?? 0,
      comments: json['comments'] ?? 0,
      shares: json['shares'] ?? 0,
    );
  }
}

class Recommendation {
  final int id;
  final String publisher;
  final String publisherIcon;
  final bool publisherVerified;
  final String date;
  final String title;
  final String category;
  final bool isFollowing;
  final String image;
  final Stats? stats;
  final bool? isBookmarked;

  Recommendation({
    required this.id,
    required this.publisher,
    required this.publisherIcon,
    required this.publisherVerified,
    required this.date,
    required this.title,
    required this.category,
    required this.isFollowing,
    required this.image,
    this.stats,
    this.isBookmarked,
  });

  factory Recommendation.fromJson(Map<String, dynamic> json) {
    return Recommendation(
      id: json['id'] ?? 0,
      publisher: json['publisher'] ?? '',
      publisherIcon: json['publisher_icon'] ?? '',
      publisherVerified: json['publisher_verified'] ?? false,
      date: json['date'] ?? '',
      title: json['title'] ?? '',
      category: json['category'] ?? '',
      isFollowing: json['is_following'] ?? false,
      image: json['image'] ?? '',
      stats:
      json['stats'] != null ? Stats.fromJson(json['stats']) : null,
      isBookmarked: json['is_bookmarked'],
    );
  }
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

  factory PublisherStats.fromJson(Map<String, dynamic> json) {
    return PublisherStats(
      newsCount: json['news_count']?.toString() ?? '',
      followers: json['followers']?.toString() ?? '',
      following: (json['following'] ?? 0) is int
          ? json['following']
          : int.tryParse(json['following']?.toString() ?? '0') ?? 0,
    );
  }
}

class PublisherModel {
  final String username;
  final String name;
  final bool verified;
  final String logo;
  final String bio;
  final PublisherStats stats;
  final bool isFollowing;

  PublisherModel({
    required this.username,
    required this.name,
    required this.verified,
    required this.logo,
    required this.bio,
    required this.stats,
    required this.isFollowing,
  });

  factory PublisherModel.fromJson(Map<String, dynamic> json) {
    return PublisherModel(
      username: json['username'] ?? '',
      name: json['name'] ?? '',
      verified: json['verified'] ?? false,
      logo: json['logo'] ?? '',
      bio: json['bio'] ?? '',
      stats: PublisherStats.fromJson(json['stats'] ?? {}),
      isFollowing: json['is_following'] ?? false,
    );
  }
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

  factory ForbesFilters.fromJson(Map<String, dynamic> json) {
    return ForbesFilters(
      sortBy: (json['sort_by'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      activeSort: json['active_sort'] ?? '',
      viewMode: json['view_mode'] ?? '',
    );
  }
}

class ForbesNews {
  final int id;
  final String title;
  final String category;
  final String date;
  final String publisher;
  final bool publisherVerified;
  final String image;
  final Stats? stats;
  final bool isBookmarked;

  ForbesNews({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.publisher,
    required this.publisherVerified,
    required this.image,
    this.stats,
    required this.isBookmarked,
  });

  factory ForbesNews.fromJson(Map<String, dynamic> json) {
    return ForbesNews(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      category: json['category'] ?? '',
      date: json['date'] ?? '',
      publisher: json['publisher'] ?? '',
      publisherVerified: json['publisher_verified'] ?? false,
      image: json['image'] ?? '',
      stats:
      json['stats'] != null ? Stats.fromJson(json['stats']) : null,
      isBookmarked: json['is_bookmarked'] ?? false,
    );
  }
}

class ForbesDetails {
  final PublisherModel publisher;
  final ForbesFilters filters;
  final List<ForbesNews> news;

  ForbesDetails({
    required this.publisher,
    required this.filters,
    required this.news,
  });

  factory ForbesDetails.fromJson(Map<String, dynamic> json) {
    return ForbesDetails(
      publisher: PublisherModel.fromJson(json['publisher'] ?? {}),
      filters: ForbesFilters.fromJson(json['filters'] ?? {}),
      news: (json['news'] as List<dynamic>? ?? [])
          .map((e) => ForbesNews.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class AppData {
  final UserModel user;
  final List<TrendingNews> trendingNews;
  final List<Recommendation> recommendations;
  final ForbesDetails forbesDetails;

  AppData({
    required this.user,
    required this.trendingNews,
    required this.recommendations,
    required this.forbesDetails,
  });

  factory AppData.fromJson(Map<String, dynamic> json) {
    return AppData(
      user: UserModel.fromJson(json['user'] ?? {}),
      trendingNews: (json['trending_news'] as List<dynamic>? ?? [])
          .map((e) => TrendingNews.fromJson(e as Map<String, dynamic>))
          .toList(),
      recommendations: (json['recommendations'] as List<dynamic>? ?? [])
          .map((e) => Recommendation.fromJson(e as Map<String, dynamic>))
          .toList(),
      forbesDetails:
      ForbesDetails.fromJson(json['forbes_details'] ?? {}),
    );
  }
}
