# Guia de Integração das Novas Rotas

## 🔄 Atualizar `lib/app/app_routes.dart`

Adicione os novos imports e rotas:

```dart
import 'package:get/get.dart';
import '../modules/auth/ui/login_page.dart';
import '../modules/auth/ui/register_page.dart';
import '../modules/passenger/ui/passenger_home_page.dart';
import '../modules/driver/ui/driver_home_page.dart';
import '../modules/ratings/ui/rating_submission_page.dart';
import '../modules/ratings/ui/user_profile_with_ratings_page.dart';
import '../modules/rides/ui/ride_history_page.dart';

class AppRoutes {
  static final pages = [
    // Auth
    GetPage(
      name: '/login',
      page: () => const LoginPage(),
    ),
    GetPage(
      name: '/register',
      page: () => const RegisterPage(),
    ),

    // Passenger
    GetPage(
      name: '/passenger-home',
      page: () => const PassengerHomePage(),
    ),

    // Driver
    GetPage(
      name: '/driver-home',
      page: () => const DriverHomePage(),
    ),

    // Ratings
    GetPage(
      name: '/rating-submission',
      page: () {
        final rideId = Get.arguments['rideId'] as String;
        final toUserId = Get.arguments['toUserId'] as String;
        final userName = Get.arguments['userName'] as String;
        final userImage = Get.arguments['userImage'] as String?;

        return RatingSubmissionPage(
          rideId: rideId,
          toUserId: toUserId,
          userName: userName,
          userImage: userImage,
        );
      },
    ),
    GetPage(
      name: '/user-profile-ratings',
      page: () {
        final userId = Get.arguments['userId'] as String;
        final userName = Get.arguments['userName'] as String;
        final userImage = Get.arguments['userImage'] as String?;
        final userType = Get.arguments['userType'] as String;

        return UserProfileWithRatingsPage(
          userId: userId,
          userName: userName,
          userImage: userImage,
          userType: userType,
        );
      },
    ),

    // Rides
    GetPage(
      name: '/ride-history',
      page: () {
        final userId = Get.arguments['userId'] as String;
        final userType = Get.arguments['userType'] as String;

        return RideHistoryPage(
          userId: userId,
          userType: userType,
        );
      },
    ),
  ];
}
```

## 📱 Como Navegar

### Para a página de avaliação:
```dart
Get.toNamed('/rating-submission', arguments: {
  'rideId': 'ride_123',
  'toUserId': 'driver_456',
  'userName': 'João Silva',
  'userImage': null, // ou URL da imagem
});
```

### Para o perfil com avaliações:
```dart
Get.toNamed('/user-profile-ratings', arguments: {
  'userId': 'driver_456',
  'userName': 'João Silva',
  'userImage': null,
  'userType': 'driver', // 'driver' ou 'passenger'
});
```

### Para histórico de corridas:
```dart
Get.toNamed('/ride-history', arguments: {
  'userId': 'user_123',
  'userType': 'passenger', // 'driver' ou 'passenger'
});
```

## 🎯 Exemplo de Integração Completa

### Após uma corrida ser concluída (em um controller):
```dart
// 1. Mostrar page de avaliação
final ratingResult = await Get.toNamed('/rating-submission', arguments: {
  'rideId': ride.id,
  'toUserId': ride.driverId,
  'userName': ride.driverName,
  'userImage': ride.driverImage,
});

// 2. Se avaliação foi enviada, atualizar histórico
if (ratingResult == true) {
  // Recarregar histórico de corridas
  rideController.loadRideHistory(
    userId: authController.user.value!.id,
    userType: authController.user.value!.userType,
  );
}

// 3. Ver perfil com avaliações do motorista
Get.toNamed('/user-profile-ratings', arguments: {
  'userId': ride.driverId,
  'userName': ride.driverName,
  'userImage': ride.driverImage,
  'userType': 'driver',
});
```

## 🔗 Links de Navegação Úteis

### PassengerHomePage
Adicionar botão para histórico:
```dart
ElevatedButton(
  onPressed: () => Get.toNamed('/ride-history', arguments: {
    'userId': authController.user.value!.id,
    'userType': 'passenger',
  }),
  child: const Text('Ver Histórico'),
),
```

### DriverHomePage
Adicionar botão para histórico:
```dart
ElevatedButton(
  onPressed: () => Get.toNamed('/ride-history', arguments: {
    'userId': authController.user.value!.id,
    'userType': 'driver',
  }),
  child: const Text('Ver Meu Histórico'),
),
```

### Card de Usuário
Adicionar navegação para perfil:
```dart
GestureDetector(
  onTap: () => Get.toNamed('/user-profile-ratings', arguments: {
    'userId': userId,
    'userName': userName,
    'userImage': userImage,
    'userType': userType,
  }),
  child: UserCard(...),
),
```

## ✅ Checklist de Integração

- [ ] Adicionar imports em `app_routes.dart`
- [ ] Adicionar páginas em `GetPage` list
- [ ] Testar navegação com `Get.toNamed()`
- [ ] Verificar passagem de arguments
- [ ] Adicionar botões nas páginas existentes
- [ ] Testar fluxo completo: login → corrida → avaliação → histórico
- [ ] Validar estado dos controladores
- [ ] Testar infinite scroll em histórico
- [ ] Testar filtros em histórico
- [ ] Verificar cache de avaliações

