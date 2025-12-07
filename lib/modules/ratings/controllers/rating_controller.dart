import 'package:get/get.dart';
import '../data/rating_repository.dart';
import '../domain/rating.dart';

class RatingController extends GetxController {
  final RatingRepository repository;

  RatingController({required this.repository});

  // States
  final Rx<double> selectedRating = 0.0.obs;
  final RxString comment = ''.obs;
  final RxList<String> selectedTags = <String>[].obs;
  final Rx<RatingStats?> ratingStats = Rx<RatingStats?>(null);
  final RxList<Rating> userRatings = <Rating>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSubmitting = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString successMessage = ''.obs;

  // Constantes
  static const List<String> defaultTags = [
    'Motorista educado',
    'Carro limpo',
    'Ótimo comunicador',
    'Rota eficiente',
    'Chegou rápido',
    'Preço justo',
    'Segurança',
    'Profissional',
  ];

  static const List<String> driverTags = [
    'Motorista educado',
    'Carro limpo',
    'Seguro',
    'Profissional',
    'Comunicativo',
  ];

  static const List<String> passengerTags = [
    'Passageiro educado',
    'Limpou depois',
    'Comunicativo',
    'Pontual',
    'Respeitoso',
  ];

  /// Resetar formulário
  void resetForm() {
    selectedRating.value = 0.0;
    comment.value = '';
    selectedTags.clear();
    errorMessage.value = '';
    successMessage.value = '';
  }

  /// Atualizar rating selecionado
  void setRating(double rating) {
    selectedRating.value = rating;
    errorMessage.value = '';
  }

  /// Atualizar comentário
  void setComment(String text) {
    comment.value = text;
  }

  /// Toggle tag selecionada
  void toggleTag(String tag) {
    if (selectedTags.contains(tag)) {
      selectedTags.remove(tag);
    } else {
      selectedTags.add(tag);
    }
  }

  /// Validar formulário
  bool validateForm() {
    if (selectedRating.value == 0.0) {
      errorMessage.value = 'Por favor, selecione uma avaliação';
      return false;
    }
    if (selectedRating.value < 4.0 && comment.isEmpty) {
      errorMessage.value = 'Por favor, adicione um comentário para avaliações baixas';
      return false;
    }
    return true;
  }

  /// Enviar avaliação
  Future<bool> submitRating({
    required String rideId,
    required String toUserId,
  }) async {
    if (!validateForm()) {
      return false;
    }

    try {
      isSubmitting.value = true;
      errorMessage.value = '';

      final rating = await repository.submitRating(
        rideId: rideId,
        toUserId: toUserId,
        rating: selectedRating.value,
        comment: comment.value.isEmpty ? null : comment.value,
        tags: selectedTags.toList(),
      );

      successMessage.value = 'Avaliação enviada com sucesso!';
      resetForm();
      return true;
    } catch (e) {
      errorMessage.value = 'Erro ao enviar avaliação: $e';
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  /// Obter estatísticas do usuário
  Future<void> fetchUserRatingStats(String userId) async {
    try {
      isLoading.value = true;
      ratingStats.value = await repository.getUserRatingStats(userId);
    } catch (e) {
      errorMessage.value = 'Erro ao carregar estatísticas: $e';
    } finally {
      isLoading.value = false;
    }
  }

  /// Obter avaliações do usuário
  Future<void> fetchUserRatings({
    required String userId,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      isLoading.value = true;
      final ratings = await repository.getUserRatings(
        userId: userId,
        page: page,
        limit: limit,
      );
      userRatings.value = ratings;
    } catch (e) {
      errorMessage.value = 'Erro ao carregar avaliações: $e';
    } finally {
      isLoading.value = false;
    }
  }

  /// Verificar se pode avaliar
  Future<bool> canRateUser({
    required String rideId,
    required String toUserId,
  }) async {
    try {
      final hasRated = await repository.hasRatedUser(
        rideId: rideId,
        toUserId: toUserId,
      );
      return !hasRated;
    } catch (e) {
      return true; // Permitir por padrão se houver erro
    }
  }

  /// Obter cor baseada na avaliação
  Color getRatingColor(double rating) {
    if (rating >= 4.5) return const Color(0xFF4CAF50); // Verde
    if (rating >= 4.0) return const Color(0xFF8BC34A); // Verde claro
    if (rating >= 3.0) return const Color(0xFFFFC107); // Amarelo
    if (rating >= 2.0) return const Color(0xFFFF9800); // Laranja
    return const Color(0xFFF44336); // Vermelho
  }

  /// Obter ícone baseado na avaliação
  String getRatingLabel(double rating) {
    if (rating >= 4.8) return 'Excelente';
    if (rating >= 4.0) return 'Muito Bom';
    if (rating >= 3.0) return 'Bom';
    if (rating >= 2.0) return 'Aceitável';
    return 'Ruim';
  }
}
