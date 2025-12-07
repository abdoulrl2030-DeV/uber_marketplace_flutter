# 📚 Exemplos de Uso - Ratings & Ride History

## 1. Integrar Botões no PassengerHomePage

```dart
// lib/modules/passenger/ui/passenger_home_page.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../ratings/ratings.dart';
import '../../rides/rides.dart';

class PassengerHomePage extends StatelessWidget {
  const PassengerHomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Uber Marketplace'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Seção de Ações Rápidas
              Text(
                'Ações Rápidas',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              
              // Botão Histórico
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Get.toNamed('/ride-history', arguments: {
                    'userId': authController.user.value!.id,
                    'userType': 'passenger',
                  }),
                  icon: const Icon(Icons.history),
                  label: const Text('Ver Histórico de Corridas'),
                ),
              ),
              const SizedBox(height: 12),
              
              // Botão Minhas Avaliações
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Get.toNamed('/user-profile-ratings', arguments: {
                    'userId': authController.user.value!.id,
                    'userName': authController.user.value!.name,
                    'userImage': authController.user.value!.profileImage,
                    'userType': 'passenger',
                  }),
                  icon: const Icon(Icons.star),
                  label: const Text('Minhas Avaliações'),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // ... resto do código
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## 2. Fluxo Completo Após Corrida

```dart
// Controller customizado para gerenciar fluxo pós-corrida

import 'package:get/get.dart';
import '../modules/ratings/ratings.dart';
import '../modules/rides/rides.dart';
import '../modules/auth/auth.dart';

class PostRideController extends GetxController {
  final ratingController = Get.find<RatingController>();
  final rideController = Get.find<RideController>();
  final authController = Get.find<AuthController>();

  /// Fluxo completo após terminar uma corrida
  Future<void> handleRideCompletion(Ride ride) async {
    // 1. Mostrar notificação de corrida concluída
    Get.snackbar(
      'Corrida Concluída',
      'Sua corrida de ${ride.distance.toStringAsFixed(1)} km terminou!',
      duration: const Duration(seconds: 3),
    );

    // 2. Verificar se pode avaliar o motorista
    final canRate = await ratingController.canRateUser(
      rideId: ride.id,
      toUserId: ride.driverId,
    );

    if (!canRate) {
      Get.snackbar('Atenção', 'Você já avaliou este motorista');
      return;
    }

    // 3. Aguardar 2 segundos
    await Future.delayed(const Duration(seconds: 2));

    // 4. Mostrar página de avaliação
    final ratingResult = await Get.toNamed(
      '/rating-submission',
      arguments: {
        'rideId': ride.id,
        'toUserId': ride.driverId,
        'userName': ride.driverName,
        'userImage': ride.driverImage,
      },
    );

    // 5. Se avaliação foi enviada com sucesso
    if (ratingResult == true) {
      Get.snackbar(
        'Sucesso',
        'Avaliação enviada com sucesso!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // 6. Recarregar histórico de corridas
      await rideController.loadRideHistory(
        userId: authController.user.value!.id,
        userType: 'passenger',
      );
    }
  }

  /// Abrir perfil de um motorista com avaliações
  void openDriverProfile(Ride ride) {
    Get.toNamed(
      '/user-profile-ratings',
      arguments: {
        'userId': ride.driverId,
        'userName': ride.driverName,
        'userImage': ride.driverImage,
        'userType': 'driver',
      },
    );
  }

  /// Ver histórico de corridas com um motorista específico
  void viewRideHistoryWithDriver(String driverId) {
    rideController.setStatusFilter('completed');
    Get.toNamed(
      '/ride-history',
      arguments: {
        'userId': Get.find<AuthController>().user.value!.id,
        'userType': 'passenger',
      },
    );
  }
}
```

---

## 3. Widget Reutilizável para Avaliação Rápida

```dart
// lib/shared/components/quick_rating_widget.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../modules/ratings/ratings.dart';

class QuickRatingWidget extends StatelessWidget {
  final String rideId;
  final String toUserId;
  final String userName;
  final String? userImage;
  final VoidCallback? onRatingComplete;

  const QuickRatingWidget({
    Key? key,
    required this.rideId,
    required this.toUserId,
    required this.userName,
    this.userImage,
    this.onRatingComplete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RatingController>();

    return AlertDialog(
      title: Text('Avaliar $userName'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Avatar
            CircleAvatar(
              radius: 40,
              backgroundImage: userImage != null
                  ? NetworkImage(userImage!)
                  : null,
              child: userImage == null
                  ? const Icon(Icons.person, size: 40)
                  : null,
            ),
            const SizedBox(height: 16),

            // Seletor de estrelas
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 1; i <= 5; i++)
                    GestureDetector(
                      onTap: () => controller.setRating(i.toDouble()),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Icon(
                          controller.selectedRating.value >= i
                              ? Icons.star
                              : Icons.star_border,
                          size: 32,
                          color: Colors.amber,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text('Pular'),
        ),
        ElevatedButton(
          onPressed: () async {
            final success = await controller.submitRating(
              rideId: rideId,
              toUserId: toUserId,
            );

            if (success) {
              Get.back();
              onRatingComplete?.call();
            }
          },
          child: const Text('Avaliar'),
        ),
      ],
    );
  }
}

// Uso:
// showDialog(
//   context: context,
//   builder: (context) => QuickRatingWidget(
//     rideId: ride.id,
//     toUserId: ride.driverId,
//     userName: ride.driverName,
//     userImage: ride.driverImage,
//     onRatingComplete: () {
//       Get.snackbar('Sucesso', 'Avaliação enviada!');
//     },
//   ),
// );
```

---

## 4. Cartão de Usuário com Link para Perfil

```dart
// lib/shared/components/user_card_with_rating.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../modules/ratings/ratings.dart';

class UserCardWithRating extends StatelessWidget {
  final String userId;
  final String userName;
  final String? userImage;
  final double? rating;
  final int? totalRatings;
  final String userType; // 'passenger' ou 'driver'

  const UserCardWithRating({
    Key? key,
    required this.userId,
    required this.userName,
    this.userImage,
    this.rating,
    this.totalRatings,
    required this.userType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ratingController = Get.find<RatingController>();

    return GestureDetector(
      onTap: () => Get.toNamed(
        '/user-profile-ratings',
        arguments: {
          'userId': userId,
          'userName': userName,
          'userImage': userImage,
          'userType': userType,
        },
      ),
      child: Card(
        elevation: 0,
        color: Colors.grey.shade50,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: 30,
                backgroundImage: userImage != null
                    ? NetworkImage(userImage!)
                    : null,
                child: userImage == null
                    ? const Icon(Icons.person)
                    : null,
              ),
              const SizedBox(width: 12),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    if (rating != null)
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            size: 14,
                            color: ratingController.getRatingColor(rating!),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '$rating (${totalRatings ?? 0})',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  color: ratingController.getRatingColor(
                                    rating!,
                                  ),
                                ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),

              // Arrow
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## 5. Listar Corridas Recentes com Quick Rating

```dart
// Widget para mostrar corridas recentes na home

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../modules/rides/rides.dart';

class RecentRidesWidget extends StatelessWidget {
  final String userId;
  final String userType;

  const RecentRidesWidget({
    Key? key,
    required this.userId,
    required this.userType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RideController>();

    return Obx(() {
      if (controller.rides.isEmpty) {
        return const Center(child: Text('Nenhuma corrida recente'));
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.rides.take(3).length,
        itemBuilder: (context, index) {
          final ride = controller.rides[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: Icon(
                controller.getRideTypeIcon(ride.rideType),
                color: controller.getRideTypeColor(ride.rideType),
              ),
              title: Text(
                '${ride.pickupLocation} → ${ride.dropoffLocation}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                '${ride.startTime.toString().split(' ')[0]} - R\$ ${ride.amount.toStringAsFixed(2)}',
              ),
              trailing: !ride.hasRated && ride.status == 'completed'
                  ? ElevatedButton(
                      onPressed: () {
                        // Navegar para avaliação
                        Get.toNamed('/rating-submission', arguments: {
                          'rideId': ride.id,
                          'toUserId': ride.driverId,
                          'userName': ride.driverName,
                          'userImage': ride.driverImage,
                        });
                      },
                      child: const Text('Avaliar'),
                    )
                  : const Icon(Icons.check, color: Colors.green),
            ),
          );
        },
      );
    });
  }
}
```

---

## 6. Estatísticas do Usuário em Dashboard

```dart
// Widget para mostrar estatísticas do motorista

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../modules/rides/rides.dart';

class DriverStatsWidget extends StatefulWidget {
  final String userId;

  const DriverStatsWidget({Key? key, required this.userId}) : super(key: key);

  @override
  State<DriverStatsWidget> createState() => _DriverStatsWidgetState();
}

class _DriverStatsWidgetState extends State<DriverStatsWidget> {
  late final RideController controller = Get.find<RideController>();

  @override
  void initState() {
    super.initState();
    controller.loadStatistics(
      userId: widget.userId,
      userType: 'driver',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        children: [
          _buildStatTile(
            context,
            'Corridas',
            controller.statistics['totalRides'].toString(),
            Icons.directions_car,
          ),
          _buildStatTile(
            context,
            'Ganho',
            controller.getStatisticValue('totalEarnings', format: 'currency'),
            Icons.attach_money,
          ),
          _buildStatTile(
            context,
            'Distância',
            controller.getStatisticValue('totalDistance', format: 'distance'),
            Icons.route,
          ),
          _buildStatTile(
            context,
            'Taxa',
            controller.getStatisticValue('completionRate', format: 'percentage'),
            Icons.check_circle,
          ),
        ],
      ),
    );
  }

  Widget _buildStatTile(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Card(
      elevation: 0,
      color: Colors.grey.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: Colors.black54),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Colors.grey,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## 7. Migração de Dados - Sincronizar Avaliações

```dart
// Sincronizar avaliações com servidor após reconectar

import 'package:get/get.dart';
import '../modules/ratings/ratings.dart';
import '../core/services/connectivity_service.dart';

class SyncService extends GetxController {
  final ratingController = Get.find<RatingController>();

  /// Sincronizar avaliações pendentes
  Future<void> syncPendingRatings() async {
    try {
      // Obter todas as avaliações locais
      final ratings = []; // Implementar busca de local storage
      
      for (final rating in ratings) {
        try {
          // Enviar para servidor
          await ratingController.submitRating(
            rideId: rating.rideId,
            toUserId: rating.toUserId,
            rating: rating.rating,
          );
        } catch (e) {
          // Continuar com próxima se falhar
          Get.snackbar('Aviso', 'Falha ao sincronizar: $e');
        }
      }

      Get.snackbar('Sucesso', 'Avaliações sincronizadas!');
    } catch (e) {
      Get.snackbar('Erro', 'Erro ao sincronizar: $e');
    }
  }
}
```

---

## 📌 Resumo de Integração

| Página | Controller | Modelo | Uso |
|--------|-----------|--------|-----|
| RatingSubmissionPage | RatingController | Rating | Enviar avaliação |
| UserProfileWithRatingsPage | RatingController | RatingStats | Ver avaliações |
| RideHistoryPage | RideController | Ride | Histórico com filtros |
| QuickRatingWidget | RatingController | Rating | Avaliação rápida |
| UserCardWithRating | RatingController | User | Link para perfil |
| RecentRidesWidget | RideController | Ride | Corridas na home |
| DriverStatsWidget | RideController | Stats | Dashboard |

