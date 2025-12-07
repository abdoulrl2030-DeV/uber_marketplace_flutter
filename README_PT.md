# Uber Marketplace - Guia de Configuração e Build

Este é um projeto Flutter completo para um marketplace estilo Uber com suporte para passageiros e motoristas.

## 🚀 Recursos Principais

- ✅ Autenticação segura (Login/Registro)
- ✅ Gerenciamento de tokens e sessão
- ✅ Armazenamento seguro de credenciais
- ✅ Interface para passageiros
- ✅ Interface para motoristas
- ✅ Integração com Google Maps
- ✅ Notificações push (Firebase)
- ✅ Pagamentos (Razorpay)
- ✅ Serviço de localização
- ✅ Permissões de câmera e microfone

## 📋 Pré-requisitos

- **Flutter**: 3.13.0 ou superior
- **Dart**: 3.0.0 ou superior
- **Android SDK**: API 21+
- **Java JDK**: 11+
- **Xcode** (opcional, para iOS)

## 🛠 Instalação

### 1. Clonar o repositório

```bash
git clone https://github.com/seu-usuario/uber_marketplace_flutter.git
cd uber_marketplace_flutter
```

### 2. Instalar dependências

```bash
flutter clean
flutter pub get
```

### 3. Gerar código gerado

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## 📱 Estrutura do Projeto

```
lib/
├── app/
│   ├── app_widget.dart       # Widget principal da aplicação
│   ├── app_routes.dart       # Definição de rotas
│   └── app_controller.dart   # Controlador global e injeção de dependências
│
├── core/
│   ├── config/
│   │   ├── env.dart          # Variáveis de ambiente
│   │   └── app_constants.dart # Constantes da aplicação
│   ├── security/
│   │   ├── encryption_service.dart    # Serviço de criptografia
│   │   ├── token_manager.dart         # Gerenciamento de tokens
│   │   └── secure_storage.dart        # Armazenamento seguro
│   ├── network/
│   │   ├── dio_client.dart   # Cliente HTTP
│   │   └── interceptors/
│   │       └── auth_interceptor.dart  # Interceptor de autenticação
│   ├── services/
│   │   ├── location_service.dart      # Serviço de localização
│   │   ├── permissions_service.dart   # Gerenciamento de permissões
│   │   └── push_notification_service.dart # Notificações push
│   ├── errors/                        # Tratamento de erros
│   ├── utils/                         # Utilitários
│   └── widgets/                       # Widgets reutilizáveis
│
├── modules/
│   ├── auth/
│   │   ├── ui/
│   │   │   ├── login_page.dart
│   │   │   └── register_page.dart
│   │   ├── controllers/
│   │   │   └── auth_controller.dart
│   │   ├── domain/
│   │   │   ├── user.dart
│   │   │   └── auth_response.dart
│   │   └── data/
│   │       ├── auth_api_client.dart
│   │       ├── auth_local_datasource.dart
│   │       └── auth_repository.dart
│   ├── passenger/
│   │   ├── ui/
│   │   │   └── passenger_home_page.dart
│   │   └── controllers/
│   │       └── passenger_controller.dart
│   ├── driver/
│   │   ├── ui/
│   │   │   └── driver_home_page.dart
│   │   └── controllers/
│   │       └── driver_controller.dart
│   ├── payments/
│   │   ├── ui/
│   │   └── controllers/
│   └── rides/
│       ├── ui/
│       └── controllers/
│
└── shared/
    ├── components/
    │   ├── custom_button.dart
    │   └── custom_text_field.dart
    ├── themes/
    │   └── app_theme.dart
    ├── extensions/              # Extensões de tipos
    └── helpers/                 # Funções auxiliares
```

## 🔑 Configuração de Variáveis de Ambiente

Crie um arquivo `.env` na raiz do projeto:

```
API_BASE_URL=https://api.ubermkt.com/v1
FIREBASE_PROJECT_ID=uber-marketplace-prod
GOOGLE_MAPS_API_KEY=sua_chave_aqui
RAZORPAY_KEY_ID=sua_chave_aqui
ENVIRONMENT=production
```

## 🏃 Executar a Aplicação

### Desenvolvimento

```bash
# Release mode com hot reload
flutter run -r

# Debug mode
flutter run

# Especificar dispositivo
flutter run -d <device_id>
```

### Listar dispositivos

```bash
flutter devices
```

## 🧪 Testes

```bash
# Executar todos os testes
flutter test

# Com cobertura
flutter test --coverage
```

## 📦 Build e Deploy

### APK (Android)

```bash
# Debug
flutter build apk --debug

# Release (recomendado)
flutter build apk --release

# Múltiplas ABIs
flutter build apk --release --split-per-abi
```

### App Bundle (Google Play - Recomendado)

```bash
flutter build appbundle --release
```

### APK e Bundle otimizados

```bash
# Com minificação e obfuscação
flutter build apk --release --obfuscate

# Analisar tamanho
flutter build apk --release --analyze-size
```

## 📲 Publicar no Google Play

Consulte [DEPLOY_GUIDE.md](./DEPLOY_GUIDE.md) para instruções detalhadas sobre:

1. Criar certificado de signing
2. Configurar Google Play Console
3. Fazer upload do app bundle
4. Configurar store listing
5. Publicar na Google Play

## 🔐 Segurança

### Práticas Implementadas

- ✅ Armazenamento seguro de tokens (Secure Storage)
- ✅ Encriptação de dados sensíveis
- ✅ Validação de certificados SSL
- ✅ Proteção contra XSS
- ✅ Sanitização de inputs
- ✅ Logs controlados
- ✅ Tratamento de erros seguro

### Recomendações

1. **Nunca commite** credenciais ou chaves
2. Use variáveis de ambiente
3. Implemente code obfuscation
4. Atualize dependências regularmente
5. Use HTTPS em todas as requisições

## 🚦 Estado do Projeto

| Feature | Status |
|---------|--------|
| Autenticação | ✅ Implementado |
| Interface Passageiro | ✅ Implementado |
| Interface Motorista | ✅ Implementado |
| Localização | ✅ Implementado |
| Notificações | ✅ Implementado |
| Pagamentos | ⏳ Estrutura pronta |
| Maps Integração | ⏳ Estrutura pronta |
| Avaliações | ⏳ Estrutura pronta |
| Chat em Tempo Real | ⏳ Estrutura pronta |

## 📝 Licença

Este projeto está sob licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## 👥 Contribuindo

1. Faça um Fork
2. Crie uma branch (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 🐛 Reportar Bugs

Use a seção Issues do GitHub para reportar bugs.

## 📞 Suporte

Para dúvidas ou sugestões, entre em contato através dos Issues.

---

**Desenvolvido com ❤️ usando Flutter**

Última atualização: Dezembro 2024
