import 'package:dio/dio.dart';
import '../../../core/config/app_constants.dart';
import '../domain/rating.dart';

class RatingApiClient {
  final Dio dio;

  RatingApiClient({required this.dio});

  /// Enviar avaliação
  Future<Rating> submitRating({
    required String rideId,
    required String toUserId,
    required double rating,
    String? comment,
    required List<String> tags,
  }) async {
    try {
      final response = await dio.post(
        '/ratings',
        data: {
          'rideId': rideId,
          'toUserId': toUserId,
          'rating': rating,
          'comment': comment,
          'tags': tags,
        },
      );
      return Rating.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Obter avaliações de um usuário
  Future<List<Rating>> getUserRatings({
    required String userId,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await dio.get(
        '/users/$userId/ratings',
        queryParameters: {
          'page': page,
          'limit': limit,
        },
      );
      return (response.data as List)
          .map((e) => Rating.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Obter estatísticas de avaliação
  Future<RatingStats> getUserRatingStats(String userId) async {
    try {
      final response = await dio.get('/users/$userId/rating-stats');
      return RatingStats.fromJson(response.data);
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
      final response = await dio.get(
        '/ratings/check',
        queryParameters: {
          'rideId': rideId,
          'toUserId': toUserId,
        },
      );
      return response.data['hasRated'] as bool;
    } catch (e) {
      return false;
    }
  }
}
