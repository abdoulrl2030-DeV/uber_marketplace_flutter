class Rating {
  final String id;
  final String rideId;
  final String fromUserId;
  final String toUserId;
  final double rating; // 1-5 stars
  final String? comment;
  final List<String> tags; // Ex: ['friendly', 'safe', 'clean']
  final DateTime createdAt;

  Rating({
    required this.id,
    required this.rideId,
    required this.fromUserId,
    required this.toUserId,
    required this.rating,
    this.comment,
    required this.tags,
    required this.createdAt,
  });

  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      id: json['id'] as String,
      rideId: json['rideId'] as String,
      fromUserId: json['fromUserId'] as String,
      toUserId: json['toUserId'] as String,
      rating: (json['rating'] as num).toDouble(),
      comment: json['comment'] as String?,
      tags: List<String>.from(json['tags'] as List? ?? []),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'rideId': rideId,
      'fromUserId': fromUserId,
      'toUserId': toUserId,
      'rating': rating,
      'comment': comment,
      'tags': tags,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

class RatingStats {
  final double averageRating;
  final int totalRatings;
  final Map<int, int> ratingDistribution; // 1->count, 2->count, etc
  final List<String> topTags;
  final DateTime lastRatingDate;

  RatingStats({
    required this.averageRating,
    required this.totalRatings,
    required this.ratingDistribution,
    required this.topTags,
    required this.lastRatingDate,
  });

  factory RatingStats.fromJson(Map<String, dynamic> json) {
    return RatingStats(
      averageRating: (json['averageRating'] as num).toDouble(),
      totalRatings: json['totalRatings'] as int,
      ratingDistribution: Map<int, int>.from(json['ratingDistribution'] as Map),
      topTags: List<String>.from(json['topTags'] as List? ?? []),
      lastRatingDate: DateTime.parse(json['lastRatingDate'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'averageRating': averageRating,
      'totalRatings': totalRatings,
      'ratingDistribution': ratingDistribution,
      'topTags': topTags,
      'lastRatingDate': lastRatingDate.toIso8601String(),
    };
  }

  // Calcular percentual de avaliações positivas
  double get positivePercentage {
    if (totalRatings == 0) return 0;
    final positive = (ratingDistribution[4] ?? 0) + (ratingDistribution[5] ?? 0);
    return (positive / totalRatings) * 100;
  }

  // Status baseado em avaliação
  String get ratingStatus {
    if (averageRating >= 4.5) return 'Excelente';
    if (averageRating >= 4.0) return 'Muito Bom';
    if (averageRating >= 3.0) return 'Bom';
    if (averageRating >= 2.0) return 'Aceitável';
    return 'Ruim';
  }
}
