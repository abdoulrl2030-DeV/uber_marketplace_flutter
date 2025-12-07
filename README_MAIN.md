# 🚗 Uber Marketplace Flutter - Complete Production App

[![Flutter](https://img.shields.io/badge/Flutter-3.13.0+-blue.svg)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0.0+-blue.svg)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Production%20Ready-brightgreen.svg)](#)

Um aplicativo Flutter completo e pronto para produção de um marketplace estilo Uber com suporte total para passageiros, motoristas, pagamentos e muito mais.

## 🎯 Características Principais

### ✨ Autenticação & Segurança
- ✅ Sistema de login/registro seguro
- ✅ Autenticação com tokens JWT
- ✅ Armazenamento seguro de credenciais (Secure Storage)
- ✅ Encriptação de dados sensíveis
- ✅ Gerenciamento automático de sessão
- ✅ Interceptores HTTP para autenticação

### 👤 Módulo de Passageiro
- ✅ Interface intuitiva para solicitar caronas
- ✅ Histórico de corridas
- ✅ Múltiplas opções de serviço (Uber X, Premier, Moto)
- ✅ Pagamento integrado
- ✅ Avaliação de motoristas
- ✅ Rastreamento em tempo real

### 🚗 Módulo de Motorista
- ✅ Interface para aceitar caronas
- ✅ Toggle Online/Offline
- ✅ Histórico de corridas
- ✅ Ganhos e estatísticas
- ✅ Documentos e verificação
- ✅ Rastreamento de localização

### 🗺️ Localização & Mapas
- ✅ Google Maps integrado
- ✅ Serviço de geolocalização
- ✅ Cálculo de distância
- ✅ Rotas otimizadas
- ✅ Permissões de localização

### 💳 Pagamentos
- ✅ Integração Razorpay
- ✅ Múltiplos métodos de pagamento
- ✅ Histórico de transações
- ✅ Suporte a múltiplas moedas
- ✅ Recibos automáticos

### 🔔 Notificações
- ✅ Firebase Cloud Messaging (FCM)
- ✅ Notificações push em tempo real
- ✅ Notificações de novas corridas
- ✅ Atualizações de status
- ✅ Reminders e alertas

### 🎨 Interface & UX
- ✅ Design Material 3
- ✅ Tema customizado consistente
- ✅ Layout responsivo
- ✅ Componentes reutilizáveis
- ✅ Animações suaves
- ✅ Modo dark (estrutura pronta)

## 📂 Estrutura do Projeto

```
lib/
├── app/                           # Configuração principal
│   ├── app_widget.dart           # Widget raiz
│   ├── app_routes.dart           # Rotas da aplicação
│   └── app_controller.dart       # Injeção de dependências
│
├── core/                          # Código núcleo
│   ├── config/                   # Configuração
│   ├── security/                 # Autenticação & Segurança
│   ├── network/                  # HTTP & API
│   ├── errors/                   # Exceções customizadas
│   ├── services/                 # Serviços externos
│   └── widgets/
│
├── modules/                       # Recursos principais
│   ├── auth/
│   ├── passenger/
│   ├── driver/
│   ├── payments/
│   └── rides/
│
└── shared/                        # Código compartilhado
    ├── components/
    ├── themes/
    ├── extensions/
    └── helpers/
```

## 🚀 Começando

### Pré-requisitos

- Flutter 3.13.0+
- Dart 3.0.0+
- Android SDK (API 21+)
- Java JDK 11+

### Instalação Rápida

```bash
# 1. Clonar repositório
git clone https://github.com/seu-usuario/uber_marketplace_flutter.git
cd uber_marketplace_flutter

# 2. Instalar dependências
flutter clean
flutter pub get

# 3. Gerar código
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Executar
flutter run -r
```

## 📚 Documentação

| Guia | Descrição |
|------|-----------|
| [GETTING_STARTED.md](GETTING_STARTED.md) | Guia rápido de início |
| [DEPLOY_GUIDE.md](DEPLOY_GUIDE.md) | Guia completo de deploy no Google Play |
| [ANDROID_CONFIG.md](ANDROID_CONFIG.md) | Configuração específica do Android |
| [DEPLOY_CHECKLIST.md](DEPLOY_CHECKLIST.md) | Checklist antes de publicar |
| [README_PT.md](README_PT.md) | Documentação em Português |

## 🛠 Tecnologias Utilizadas

- **Flutter 3.13.0** - Framework UI
- **GetX 4.6.6** - Gerenciamento de estado
- **Dio 5.3.1** - Cliente HTTP
- **Firebase** - Notificações push
- **Google Maps** - Integração de mapas
- **Razorpay** - Pagamentos
- **Flutter Secure Storage** - Armazenamento seguro

## 📱 Build & Deploy

### APK
```bash
flutter build apk --release --split-per-abi
```

### App Bundle (Google Play)
```bash
flutter build appbundle --release
```

Veja [DEPLOY_GUIDE.md](DEPLOY_GUIDE.md) para instruções completas.

## 🔐 Segurança

- ✅ Tokens em Secure Storage
- ✅ Encriptação AES-256
- ✅ Proteção contra XSS/CSRF
- ✅ Sem hardcoded secrets
- ✅ Obfuscação de código

## 📝 Licença

MIT License - veja [LICENSE](LICENSE)

## 👨‍💻 Desenvolvido com ❤️ usando Flutter

---

**Status**: ✅ Production Ready | **Versão**: 1.0.0 | **Última Atualização**: Dezembro 2024
