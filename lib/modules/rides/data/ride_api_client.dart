import '../domain/ride.dart';

class RideApiClient {
  // Simulado para demonstração - em produção, usar Dio/Retrofit
  
  /// Obter histórico de corridas com filtros
  Future<List<Ride>> getRideHistory({
    required String userId,
    required String userType, // 'passenger' ou 'driver'
    int page = 1,
    int limit = 20,
    String? status, // 'completed', 'cancelled', 'ongoing'
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      // Simular delay de rede
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Retornar dados simulados
      return _generateMockRides(userType);
    } catch (e) {
      throw Exception('Erro ao buscar histórico de corridas: $e');
    }
  }

  /// Obter detalhes de uma corrida
  Future<Ride> getRideDetails(String rideId) async {
    try {
      await Future.delayed(const Duration(milliseconds: 300));
      return _generateMockRides('passenger').first;
    } catch (e) {
      throw Exception('Erro ao buscar detalhes da corrida: $e');
    }
  }

  /// Obter estatísticas de corridas
  Future<Map<String, dynamic>> getRideStatistics({
    required String userId,
    required String userType,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      await Future.delayed(const Duration(milliseconds: 400));
      
      return {
        'totalRides': 156,
        'totalEarnings': 4680.50,
        'totalDistance': 1540.5,
        'totalTime': 4800, // em minutos
        'averageRating': 4.8,
        'completionRate': 98.5,
      };
    } catch (e) {
      throw Exception('Erro ao buscar estatísticas: $e');
    }
  }

  /// Obter corridas por mês
  Future<Map<String, dynamic>> getMonthlyStats({
    required String userId,
    required String userType,
    required int year,
    required int month,
  }) async {
    try {
      await Future.delayed(const Duration(milliseconds: 300));
      
      return {
        'month': month,
        'year': year,
        'rides': 24,
        'earnings': 720.50,
        'distance': 380.5,
        'averageEarnings': 30.02,
      };
    } catch (e) {
      throw Exception('Erro ao buscar estatísticas mensais: $e');
    }
  }

  // Dados simulados
  List<Ride> _generateMockRides(String userType) {
    final now = DateTime.now();
    
    return [
      Ride(
        id: '1',
        passengerId: 'user_1',
        driverId: 'driver_1',
        pickupLocation: 'Avenida Paulista, 1000 - São Paulo',
        dropoffLocation: 'Rua Oscar Freire, 500 - São Paulo',
        pickupLat: -23.5505,
        pickupLng: -46.6333,
        dropoffLat: -23.5555,
        dropoffLng: -46.6400,
        distance: 2.5,
        duration: 12.0,
        amount: 34.50,
        baseFare: 4.50,
        surgeFare: 0.0,
        status: 'completed',
        rideType: 'UberX',
        startTime: now.subtract(const Duration(days: 1)),
        endTime: now.subtract(const Duration(days: 1, minutes: 12)),
        paymentMethod: 'card',
        driverName: 'João Silva',
        driverImage: null,
        passengerName: 'Maria Santos',
        passengerImage: null,
        driverRating: 4.8,
        passengerRating: 5.0,
        hasRated: true,
        notes: 'Ótima corrida',
      ),
      Ride(
        id: '2',
        passengerId: 'user_1',
        driverId: 'driver_2',
        pickupLocation: 'Shopping Pinheiros - São Paulo',
        dropoffLocation: 'Estação Consolação - São Paulo',
        pickupLat: -23.5505,
        pickupLng: -46.6333,
        dropoffLat: -23.5555,
        dropoffLng: -46.6400,
        distance: 3.2,
        duration: 18.0,
        amount: 42.80,
        baseFare: 4.50,
        surgeFare: 8.30,
        status: 'completed',
        rideType: 'Premier',
        startTime: now.subtract(const Duration(days: 3)),
        endTime: now.subtract(const Duration(days: 3, minutes: 18)),
        paymentMethod: 'wallet',
        driverName: 'Carlos Oliveira',
        driverImage: null,
        passengerName: 'Maria Santos',
        passengerImage: null,
        driverRating: 4.7,
        passengerRating: 4.5,
        hasRated: false,
        notes: null,
      ),
      Ride(
        id: '3',
        passengerId: 'user_1',
        driverId: 'driver_3',
        pickupLocation: 'Metrô Tatuapé - São Paulo',
        dropoffLocation: 'Avenida Brasil, 3000 - São Paulo',
        pickupLat: -23.5505,
        pickupLng: -46.6333,
        dropoffLat: -23.5555,
        dropoffLng: -46.6400,
        distance: 4.8,
        duration: 22.0,
        amount: 56.20,
        baseFare: 4.50,
        surgeFare: 0.0,
        status: 'completed',
        rideType: 'UberX',
        startTime: now.subtract(const Duration(days: 7)),
        endTime: now.subtract(const Duration(days: 7, minutes: 22)),
        paymentMethod: 'card',
        driverName: 'Pedro Costa',
        driverImage: null,
        passengerName: 'Maria Santos',
        passengerImage: null,
        driverRating: 5.0,
        passengerRating: null,
        hasRated: false,
        notes: null,
      ),
    ];
  }
}
