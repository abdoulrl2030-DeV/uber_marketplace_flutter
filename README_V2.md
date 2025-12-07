# 🚕 Uber Marketplace Flutter

Uma aplicação Flutter completa e production-ready que implementa um marketplace de transporte similar ao Uber, com autenticação segura, avaliações de usuários, histórico de corridas e muito mais.

## ✨ Características Principais

### 🔐 Autenticação & Segurança
- Login/Register com JWT
- Tokens seguros e gerenciamento de sessão
- Criptografia AES-256
- Secure Storage para credenciais
- Auth Interceptor automático

### ⭐ Sistema de Avaliações (NEW)
- Avaliação de 5 estrelas com seletor visual
- Comentários opcionais (obrigatórios para < 4 estrelas)
- Tags customizáveis com multi-select
- Estatísticas de avaliação com distribuição
- Prevenção de avaliações duplicadas
- Cache local automático

### 📜 Histórico de Corridas (NEW)
- Lista completa com infinite scroll
- Filtros avançados (status, tipo, data)
- Aba de estatísticas com KPIs
- Paginação eficiente
- Cores e ícones por tipo de corrida
- Formatação automática de valores

### 📍 Localização & Mapas
- Geolocação em tempo real
- Google Maps integrado
- Cálculo de distância automático
- Geocoding de endereços

### 🔔 Notificações
- Firebase Cloud Messaging
- Push notifications em background
- Deep linking automático

### 💳 Pagamentos
- Razorpay integrado
- Suporte a múltiplos métodos

### 🎨 UI/UX
- Material Design 3 completo
- Tema customizável
- Componentes reutilizáveis
- Responsivo para todos os tamanhos

## 🏗️ Arquitetura

```
Clean Architecture + MVVM
├── Domain (Models, Interfaces)
├── Data (API Client, Local Storage, Repository)
├── Controllers (Business Logic com GetX)
└── UI (Pages, Widgets)
```

### Padrões Implementados
- ✅ Repository Pattern
- ✅ Dependency Injection (GetX)
- ✅ State Management (GetX)
- ✅ Error Handling
- ✅ Input Validation
- ✅ Caching Strategy

## 📱 Módulos

### Core (`lib/core/`)
- **config**: Configurações e constantes
- **network**: Dio client com interceptors
- **security**: Encryption, tokens, secure storage
- **services**: Localização, permissões, notificações
- **errors**: Exception handling

### Modules (`lib/modules/`)

#### Auth
- Login/Register pages
- User management
- Token lifecycle

#### Ratings ⭐ NEW
- Página de submissão de avaliação
- Perfil com estatísticas de avaliação
- Controller com GetX
- API client e cache local

#### Rides ⭐ NEW
- Histórico de corridas
- Filtros e paginação
- Estatísticas com dashboard
- Controller completo

#### Passenger
- Home page
- Busca de motoristas

#### Driver
- Home page
- Status online/offline

### Shared (`lib/shared/`)
- Components reutilizáveis
- Temas e tipografia
- Extensões úteis
- Validators

## 🚀 Quick Start

### Pré-requisitos
- Flutter 3.13.0+
- Dart 3.0.0+
- Android SDK 21+
- Xcode 13+ (iOS)

### Instalação

```bash
# 1. Clone o repositório
git clone https://github.com/your-repo/uber_marketplace_flutter.git
cd uber_marketplace_flutter

# 2. Instale dependências
flutter pub get

# 3. Configure variáveis de ambiente
# Crie um arquivo .env.local com suas API keys
# Veja .env.example

# 4. Run
flutter run
```

### Configuração de API

```dart
// Definir API_BASE_URL
export API_BASE_URL=http://your-api.com/api

// Definir Firebase Project ID
export FIREBASE_PROJECT_ID=your-project-id

// Definir Google Maps API Key
export GOOGLE_MAPS_API_KEY=your-maps-key

// Definir Razorpay Key
export RAZORPAY_KEY_ID=your-razorpay-key
```

## 📚 Documentação

### Guias do Usuário
- [Começando](./GETTING_STARTED.md) - Setup e configuração
- [Deploy Guide](./DEPLOY_GUIDE.md) - Publicar na Google Play
- [Android Config](./ANDROID_CONFIG.md) - Configurações Android
- [Deploy Checklist](./DEPLOY_CHECKLIST.md) - Checklist final

### Guias do Desenvolvedor
- [Resumo de Melhorias](./ENHANCEMENTS_SUMMARY.md) - Novos módulos
- [Guia de Integração](./INTEGRATION_GUIDE.md) - Integrar rotas
- [Exemplos de Uso](./USAGE_EXAMPLES.md) - Exemplos práticos
- [Checklist de Testes](./TEST_CHECKLIST.md) - Testes completos
- [Status do Projeto](./PROJECT_STATUS.md) - Status final

## 💻 Uso

### Navegar para Avaliação
```dart
Get.toNamed('/rating-submission', arguments: {
  'rideId': 'ride_123',
  'toUserId': 'driver_456',
  'userName': 'João Silva',
  'userImage': null,
});
```

### Abrir Histórico de Corridas
```dart
Get.toNamed('/ride-history', arguments: {
  'userId': 'user_123',
  'userType': 'passenger',
});
```

### Ver Perfil com Avaliações
```dart
Get.toNamed('/user-profile-ratings', arguments: {
  'userId': 'driver_456',
  'userName': 'João Silva',
  'userType': 'driver',
});
```

Veja [Exemplos de Uso](./USAGE_EXAMPLES.md) para mais exemplos.

## 🔧 Configuração de Build

### Development
```bash
flutter run --debug
```

### Release
```bash
flutter build apk --release
flutter build aab --release
```

## 🧪 Testes

```bash
# Rodar testes
flutter test

# Com coverage
flutter test --coverage
```

Veja [Checklist de Testes](./TEST_CHECKLIST.md) para testes completos.

## 📊 Stack Tecnológico

| Categoria | Tecnologia | Versão |
|-----------|-----------|--------|
| Framework | Flutter | 3.13.0+ |
| Language | Dart | 3.0.0+ |
| State Mgmt | GetX | 4.6.6 |
| HTTP Client | Dio | 5.3.1 |
| Security | Flutter Secure Storage | Latest |
| Maps | Google Maps Flutter | 2.5.0 |
| Payments | Razorpay | 1.3.6 |
| Notifications | Firebase Messaging | 14.6.8 |
| Database | GetStorage/Hive | Latest |
| UI | Material Design 3 | Built-in |

## 📂 Estrutura do Projeto

```
uber_marketplace_flutter/
├── lib/
│   ├── core/                 # Core infrastructure
│   │   ├── config/
│   │   ├── network/
│   │   ├── security/
│   │   ├── services/
│   │   └── errors/
│   ├── modules/              # Feature modules
│   │   ├── auth/
│   │   ├── ratings/          # NEW ⭐
│   │   ├── rides/            # NEW ⭐
│   │   ├── passenger/
│   │   └── driver/
│   ├── shared/               # Shared components
│   │   ├── components/
│   │   ├── themes/
│   │   ├── extensions/
│   │   └── helpers/
│   ├── app/                  # App configuration
│   │   ├── app_widget.dart
│   │   ├── app_routes.dart
│   │   └── app_controller.dart
│   └── main.dart
├── android/                  # Android specific
├── ios/                      # iOS specific
├── pubspec.yaml
├── .env.example
└── README.md
```

## 🔐 Segurança

- ✅ JWT Token Authentication
- ✅ AES-256 Data Encryption
- ✅ Secure Credential Storage
- ✅ Request/Response Validation
- ✅ Error Message Handling
- ✅ HTTPS Only
- ✅ Certificate Pinning Ready

## 🎯 Features Completas

### Ratings Module
- [x] UI de submissão com validação
- [x] Perfil com estatísticas
- [x] Distribuição de avaliações
- [x] Tags customizáveis
- [x] Cache local
- [x] Prevenção de duplicatas
- [x] Controller com GetX

### Rides Module
- [x] Histórico de corridas
- [x] Filtros avançados
- [x] Paginação
- [x] Infinite scroll
- [x] Estatísticas (KPI dashboard)
- [x] Formatação de valores
- [x] Cores e ícones

## 🚀 Roadmap

### Phase 1 ✅ Completo
- Autenticação
- Estrutura base
- Avaliações (NEW)
- Histórico (NEW)

### Phase 2 - Em Desenvolvimento
- [ ] Chat real-time
- [ ] WebSocket
- [ ] Message history

### Phase 3 - Planejado
- [ ] Analytics dashboard
- [ ] Heatmaps
- [ ] Advanced search
- [ ] Favorites system

## 🤝 Contribuições

Contribuições são bem-vindas! Por favor:

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

Siga os [padrões de código](./ENHANCEMENTS_SUMMARY.md#-padrões-de-codificação) do projeto.

## 📝 Licença

Todos os direitos reservados. Projeto privado.

## 👥 Autor

Desenvolvido com ❤️

## 📞 Suporte

Para suporte, envie um email ou abra uma issue no repositório.

---

**Status**: ✅ Production-Ready v2.0  
**Última Atualização**: Novembro 2024  
**Build**: 44 arquivos | 3000+ linhas de código
