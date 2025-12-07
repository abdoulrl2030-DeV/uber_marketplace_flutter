# Getting Started Guide

## Início Rápido

### 1. Clonar e Configurar

```bash
git clone <repository>
cd uber_marketplace_flutter

# Instalar dependências
flutter clean
flutter pub get

# Gerar código
flutter pub run build_runner build --delete-conflicting-outputs
```

### 2. Configurar Variáveis de Ambiente

Crie `.env` na raiz do projeto:

```
API_BASE_URL=https://seu-api.com/v1
FIREBASE_PROJECT_ID=seu-firebase-project
GOOGLE_MAPS_API_KEY=sua-chave-maps
RAZORPAY_KEY_ID=sua-chave-razorpay
```

### 3. Executar em Desenvolvimento

```bash
flutter run
```

Para executar em modo release:

```bash
flutter run --release
```

## Estrutura de Pasta Explicada

```
lib/
├── app/                    # Configuração principal da aplicação
├── core/                   # Código compartilhado e núcleo da aplicação
│   ├── config/            # Configurações (env, constantes)
│   ├── security/          # Autenticação, tokens, criptografia
│   ├── network/           # HTTP client, interceptors
│   ├── services/          # Localização, permissões, notificações
│   ├── errors/            # Exceções customizadas
│   ├── utils/             # Funções auxiliares
│   └── widgets/           # Widgets reutilizáveis
│
├── modules/               # Recursos principais (MVVM/Clean Architecture)
│   ├── auth/             # Autenticação (login, registro)
│   ├── passenger/        # Funcionalidades de passageiro
│   ├── driver/           # Funcionalidades de motorista
│   ├── payments/         # Pagamentos
│   └── rides/            # Gerenciamento de corridas
│
└── shared/                # Código compartilhado entre módulos
    ├── components/        # Componentes UI reutilizáveis
    ├── themes/           # Tema da aplicação
    ├── extensions/       # Extensões de tipos Dart
    └── helpers/          # Funções auxiliares
```

## Padrão de Arquitetura

Este projeto usa **Clean Architecture + MVVM**:

```
Data Layer (Repository, API Client, Local Storage)
    ↓
Domain Layer (Models, Use Cases)
    ↓
Presentation Layer (UI, Controllers)
```

### Exemplo: Módulo de Autenticação

```
auth/
├── data/
│   ├── auth_api_client.dart      # Chamadas à API
│   ├── auth_local_datasource.dart # Local storage
│   └── auth_repository.dart       # Coordena data sources
├── domain/
│   ├── user.dart                  # Modelo de usuário
│   └── auth_response.dart         # Resposta de autenticação
├── controllers/
│   └── auth_controller.dart       # Lógica (GetX)
└── ui/
    ├── login_page.dart
    └── register_page.dart
```

## Gerenciamento de Estado (GetX)

### Controller Simples

```dart
class MeuController extends GetxController {
  final RxString nome = 'João'.obs;
  final RxBool isLoading = false.obs;
  
  void atualizarNome(String novoNome) {
    nome.value = novoNome;
  }
}
```

### Usar no Widget

```dart
class MeuWidget extends StatelessWidget {
  final controller = Get.put(MeuController());
  
  @override
  Widget build(BuildContext context) {
    return Obx(() => Text(controller.nome.value));
  }
}
```

## Navegação

### Rotas Nomeadas

```dart
// Definido em app_routes.dart
GetPage(
  name: Routes.login,
  page: () => const LoginPage(),
),

// Navegar
Get.toNamed(Routes.login);
Get.offNamed(Routes.passengerHome); // Remove anterior
Get.offAllNamed(Routes.login); // Limpa stack
```

## Injeção de Dependências

### Registrar Dependência

```dart
// Lazy - cria quando usado
Get.lazyPut(() => MeuService());

// Put - cria imediatamente
Get.put(MeuService());
```

### Acessar Dependência

```dart
final service = Get.find<MeuService>();
```

## Requisições HTTP (Dio)

### Cliente Configurado

```dart
final dio = Get.find<DioClient>();

try {
  final response = await dio.get('/users/profile');
} on DioException catch (e) {
  print(e.message);
}
```

## Autenticação

### Login

```dart
final authController = Get.find<AuthController>();

final success = await authController.login(
  email: 'user@example.com',
  password: 'password',
);

if (success) {
  Get.offNamed(Routes.passengerHome);
}
```

### Verificar Autenticação

```dart
Obx(() {
  if (authController.isAuthenticated.value) {
    return Text('Autenticado: ${authController.user.value?.name}');
  }
  return const Text('Não autenticado');
});
```

## Storage Local

### Salvar Dados

```dart
final storage = Get.find<SecureStorage>();
await storage.write(key: 'token', value: 'abc123');
```

### Ler Dados

```dart
final value = await storage.read(key: 'token');
```

## Extensões Úteis

```dart
// Validar email
'user@example.com'.isValidEmail(); // true

// Formatar moeda
1500.5.toCurrency(); // R$ 1.500,50

// Truncar texto
'Lorem ipsum dolor...'.truncate(10); // Lorem i...

// Time ago
DateTime.now().subtract(Duration(hours: 2)).timeAgo(); // 2 horas atrás
```

## Validators

```dart
import 'package:uber_marketplace/shared/helpers/validators.dart';

// Validar email
AppValidators.validateEmail('invalid'); // "E-mail inválido"

// Validar senha
AppValidators.validatePassword('123'); // "Senha deve ter no mínimo 8..."

// Validar telefone
AppValidators.validatePhone('1234567890'); // null (válido)
```

## Debugging

### Logger

```dart
import 'package:logger/logger.dart';

final logger = Logger();
logger.i('Info message');
logger.e('Error message');
logger.d('Debug message');
```

### Device Inspector

```bash
# Verificar dispositivos
flutter devices

# Logs em tempo real
flutter logs

# Debug com hot reload
flutter run
# Pressione 'r' para hot reload
# Pressione 'R' para hot restart
```

## Testes

### Executar Testes

```bash
flutter test

# Com cobertura
flutter test --coverage

# Teste específico
flutter test test/widget/login_test.dart
```

### Exemplo de Teste

```dart
void main() {
  group('AuthController Tests', () {
    test('Login success', () async {
      final controller = AuthController(
        authRepository: MockAuthRepository(),
      );
      
      final result = await controller.login(
        email: 'test@example.com',
        password: 'Test1234',
      );
      
      expect(result, true);
      expect(controller.isAuthenticated.value, true);
    });
  });
}
```

## Build & Deploy

### APK (Teste)

```bash
flutter build apk --release
```

### App Bundle (Google Play)

```bash
flutter build appbundle --release
```

Veja [DEPLOY_GUIDE.md](DEPLOY_GUIDE.md) para instruções detalhadas.

## Troubleshooting

### Erro: "Flutter SDK not found"

```bash
flutter --version
# Se não funcionar, instale Flutter em: https://flutter.dev/docs/get-started/install
```

### Erro: "gradle build failed"

```bash
flutter clean
flutter pub get
cd android && ./gradlew clean && cd ..
flutter build apk
```

### Erro: "Package not found"

```bash
flutter pub get
flutter pub upgrade
```

## Próximos Passos

1. ✅ Clonar repositório
2. ✅ Executar `flutter pub get`
3. ✅ Configurar variáveis de ambiente
4. ✅ Executar `flutter run`
5. 📝 Modificar código conforme necessário
6. 🔨 Build para release quando pronto
7. 🚀 Publicar no Google Play

## Recursos

- [Flutter Documentation](https://flutter.dev/docs)
- [GetX Documentation](https://pub.dev/packages/get)
- [Dio HTTP Client](https://pub.dev/packages/dio)
- [Google Play Console](https://play.google.com/console)

---

**Última atualização**: Dezembro 2024
**Versão**: 1.0.0
