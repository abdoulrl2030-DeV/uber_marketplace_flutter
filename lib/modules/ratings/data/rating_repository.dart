import '../data/rating_api_client.dart';
import '../data/rating_local_datasource.dart';
import '../domain/rating.dart';

class RatingRepository {
  final RatingApiClient apiClient;
  final RatingLocalDataSource localDataSource;

  RatingRepository({
    required this.apiClient,
    required this.localDataSource,
  });

  /// Enviar avaliação
  Future<Rating> submitRating({
    required String rideId,
    required String toUserId,
    required double rating,
    String? comment,
    required List<String> tags,
  }) async {
    try {
      final ratingObj = await apiClient.submitRating(
        rideId: rideId,
        toUserId: toUserId,
        rating: rating,
        comment: comment,
        tags: tags,
      );
      
      // Salvar localmente
      await localDataSource.saveRating(ratingObj);
      
      return ratingObj;
    } catch (e) {
      rethrow;
    }
  }

  /// Obter avaliações do usuário
  Future<List<Rating>> getUserRatings({
    required String userId,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      return await apiClient.getUserRatings(
        userId: userId,
        page: page,
        limit: limit,
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Obter estatísticas com cache local
  Future<RatingStats> getUserRatingStats(String userId) async {
    try {
      // Tentar local primeiro
      final local = localDataSource.getRatingStats(userId);
      if (local != null) {
        return local;
      }

      // Buscar da API
      final stats = await apiClient.getUserRatingStats(userId);
      
      // Salvar localmente
      await localDataSource.saveRatingStats(userId, stats);
      
      return stats;
    } catch (e) {
      rethrow;
    }
  }

  /// Verificar se já avaliou
  Future<bool> hasRatedUser({
    required String rideId,
    required String toUserId,
  }) async {
    try {
      return await apiClient.hasRatedUser(
        rideId: rideId,
        toUserId: toUserId,
      );
    } catch (e) {
      return false;
    }
  }
}
