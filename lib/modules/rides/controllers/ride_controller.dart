import 'package:get/get.dart';
import '../domain/ride.dart';
import '../data/ride_api_client.dart';

class RideController extends GetxController {
  final RideApiClient apiClient;

  RideController({required this.apiClient});

  // States
  final RxList<Ride> rides = <Ride>[].obs;
  final Rx<Ride?> selectedRide = Rx<Ride?>(null);
  final RxMap<String, dynamic> statistics = <String, dynamic>{}.obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  // Filtros
  final RxString selectedStatus = 'all'.obs; // 'all', 'completed', 'cancelled'
  final Rx<DateTime?> startDate = Rx<DateTime?>(null);
  final Rx<DateTime?> endDate = Rx<DateTime?>(null);
  final RxString selectedRideType = 'all'.obs; // 'all', 'UberX', 'Premier', 'Moto'

  // Paginação
  final RxInt currentPage = 1.obs;
  final RxBool hasMorePages = true.obs;
  final RxInt itemsPerPage = 20.obs;

  /// Carregar histórico de corridas
  Future<void> loadRideHistory({
    required String userId,
    required String userType,
    int page = 1,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final allRides = await apiClient.getRideHistory(
        userId: userId,
        userType: userType,
        page: page,
        limit: itemsPerPage.value,
        status: selectedStatus.value == 'all' ? null : selectedStatus.value,
        startDate: startDate.value,
        endDate: endDate.value,
      );

      // Filtrar por tipo de corrida se necessário
      var filteredRides = allRides;
      if (selectedRideType.value != 'all') {
        filteredRides = allRides
            .where((ride) => ride.rideType == selectedRideType.value)
            .toList();
      }

      if (page == 1) {
        rides.value = filteredRides;
      } else {
        rides.addAll(filteredRides);
      }

      currentPage.value = page;
      hasMorePages.value = filteredRides.length == itemsPerPage.value;
    } catch (e) {
      errorMessage.value = 'Erro ao carregar histórico: $e';
    } finally {
      isLoading.value = false;
    }
  }

  /// Carregar próxima página
  Future<void> loadNextPage(String userId, String userType) async {
    if (!hasMorePages.value || isLoading.value) return;
    await loadRideHistory(
      userId: userId,
      userType: userType,
      page: currentPage.value + 1,
    );
  }

  /// Obter detalhes de uma corrida
  Future<void> loadRideDetails(String rideId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      selectedRide.value = await apiClient.getRideDetails(rideId);
    } catch (e) {
      errorMessage.value = 'Erro ao carregar detalhes: $e';
    } finally {
      isLoading.value = false;
    }
  }

  /// Carregar estatísticas
  Future<void> loadStatistics({
    required String userId,
    required String userType,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      isLoading.value = true;
      final stats = await apiClient.getRideStatistics(
        userId: userId,
        userType: userType,
        startDate: startDate,
        endDate: endDate,
      );
      statistics.value = stats;
    } catch (e) {
      errorMessage.value = 'Erro ao carregar estatísticas: $e';
    } finally {
      isLoading.value = false;
    }
  }

  /// Atualizar filtro de status
  void setStatusFilter(String status) {
    selectedStatus.value = status;
    currentPage.value = 1;
    rides.clear();
  }

  /// Atualizar filtro de tipo de corrida
  void setRideTypeFilter(String rideType) {
    selectedRideType.value = rideType;
    currentPage.value = 1;
    rides.clear();
  }

  /// Atualizar intervalo de datas
  void setDateRange(DateTime? start, DateTime? end) {
    startDate.value = start;
    endDate.value = end;
    currentPage.value = 1;
    rides.clear();
  }

  /// Limpar filtros
  void clearFilters() {
    selectedStatus.value = 'all';
    selectedRideType.value = 'all';
    startDate.value = null;
    endDate.value = null;
    currentPage.value = 1;
    rides.clear();
  }

  /// Obter estatísticas formatadas
  String getStatisticValue(String key, {String? format}) {
    final value = statistics[key];
    
    switch (format) {
      case 'currency':
        return 'R\$ ${(value as num).toStringAsFixed(2)}';
      case 'distance':
        return '${(value as num).toStringAsFixed(1)} km';
      case 'time':
        final minutes = value as int;
        final hours = minutes ~/ 60;
        final mins = minutes % 60;
        return '${hours}h ${mins}m';
      case 'percentage':
        return '${(value as num).toStringAsFixed(1)}%';
      default:
        return value.toString();
    }
  }

  /// Cores por status
  Color getStatusColor(String status) {
    switch (status) {
      case 'completed':
        return const Color(0xFF4CAF50);
      case 'cancelled':
        return const Color(0xFFF44336);
      case 'ongoing':
        return const Color(0xFF2196F3);
      default:
        return Colors.grey;
    }
  }

  /// Cores por tipo de corrida
  Color getRideTypeColor(String rideType) {
    switch (rideType) {
      case 'UberX':
        return Colors.black;
      case 'Premier':
        return const Color(0xFF1565C0);
      case 'Moto':
        return const Color(0xFF00ACC1);
      case 'Eats':
        return const Color(0xFF00BFA5);
      default:
        return Colors.grey;
    }
  }

  /// Ícone por tipo de corrida
  IconData getRideTypeIcon(String rideType) {
    switch (rideType) {
      case 'UberX':
        return Icons.directions_car;
      case 'Premier':
        return Icons.local_taxi;
      case 'Moto':
        return Icons.two_wheeler;
      case 'Eats':
        return Icons.restaurant;
      default:
        return Icons.help;
    }
  }
}
