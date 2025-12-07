import 'package:get_storage/get_storage.dart';
import '../domain/rating.dart';

class RatingLocalDataSource {
  final GetStorage _storage;

  RatingLocalDataSource({GetStorage? storage})
      : _storage = storage ?? GetStorage();

  /// Salvar avaliação localmente
  Future<void> saveRating(Rating rating) async {
    final key = 'rating_${rating.id}';
    await _storage.write(key, rating.toJson());
  }

  /// Obter avaliação local
  Rating? getRating(String ratingId) {
    final json = _storage.read('rating_$ratingId');
    if (json != null) {
      return Rating.fromJson(json as Map<String, dynamic>);
    }
    return null;
  }

  /// Salvar estatísticas
  Future<void> saveRatingStats(String userId, RatingStats stats) async {
    await _storage.write('rating_stats_$userId', stats.toJson());
  }

  /// Obter estatísticas locais
  RatingStats? getRatingStats(String userId) {
    final json = _storage.read('rating_stats_$userId');
    if (json != null) {
      return RatingStats.fromJson(json as Map<String, dynamic>);
    }
    return null;
  }

  /// Limpar cache de avaliações
  Future<void> clearRatingCache(String userId) async {
    await _storage.remove('rating_stats_$userId');
  }
}
