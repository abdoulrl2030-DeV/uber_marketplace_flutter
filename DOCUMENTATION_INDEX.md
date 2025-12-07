# 📚 Índice da Documentação

Bem-vindo ao Uber Marketplace Flutter! Este é seu guia completo para navegação na documentação.

## 🚀 Comece Aqui

### Para Iniciantes
1. **[GETTING_STARTED.md](GETTING_STARTED.md)** ⭐ **LEIA PRIMEIRO**
   - Setup rápido em 3 minutos
   - Primeiro run do app
   - Explicação básica da estrutura

2. **[README_PT.md](README_PT.md)**
   - Documentação detalhada em português
   - Estrutura do projeto explicada
   - Recursos principais

### Para Avançados
1. **[PROJECT_SUMMARY.md](PROJECT_SUMMARY.md)**
   - Visão geral técnica completa
   - O que foi implementado
   - Estatísticas do projeto

2. **[ANDROID_CONFIG.md](ANDROID_CONFIG.md)**
   - Configuração específica do Android
   - ProGuard rules
   - Troubleshooting

---

## 📱 Desenvolvimento

### Configuração Inicial
```bash
bash quick_start.sh          # Setup automático
flutter run                  # Executar app
```

### Testes Locais
```bash
flutter test                 # Rodar testes
flutter analyze             # Analisar código
```

### Estrutura do Código
- Veja [GETTING_STARTED.md](GETTING_STARTED.md) → Seção "Estrutura de Pasta Explicada"
- Padrão: **Clean Architecture + MVVM com GetX**

---

## 🚀 Deploy e Publicação

### Documentação de Deploy
1. **[DEPLOY_GUIDE.md](DEPLOY_GUIDE.md)** ⭐ **GUIA PRINCIPAL**
   - Passo a passo completo
   - Certificado de signing
   - Upload no Google Play
   - Tudo que precisa saber

2. **[DEPLOY_CHECKLIST.md](DEPLOY_CHECKLIST.md)**
   - Checklist pré-publicação
   - Validação de conformidade
   - Preparação de screenshots
   - Monitoramento pós-launch

### Scripts de Deployment
```bash
./deploy.sh 1.0.0 1         # Build e preparação automática
```

---

## 🎯 Guias Específicos

### Por Funcionalidade

#### Autenticação
- Leia: [GETTING_STARTED.md](GETTING_STARTED.md) → "Autenticação"
- Arquivo: `lib/modules/auth/`

#### Integração com API
- Leia: [GETTING_STARTED.md](GETTING_STARTED.md) → "Requisições HTTP"
- Arquivo: `lib/core/network/dio_client.dart`

#### Segurança
- Leia: [ANDROID_CONFIG.md](ANDROID_CONFIG.md) → "Resolving Build Issues"
- Arquivo: `lib/core/security/`

#### Mapas e Localização
- Arquivo: `lib/core/services/location_service.dart`
- Arquivo: `lib/core/services/permissions_service.dart`

#### Notificações Push
- Arquivo: `lib/core/services/push_notification_service.dart`

---

## 📊 Referência Rápida

### Comandos Mais Usados

```bash
# Setup
flutter clean && flutter pub get && flutter pub run build_runner build

# Desenvolvimento
flutter run -r                           # Debug com hot reload
flutter run --release                    # Release mode

# Testes
flutter test                             # Rodar testes
flutter test --coverage                  # Com cobertura

# Build
flutter build apk --release              # APK simples
flutter build apk --release --split-per-abi  # APKs otimizadas
flutter build appbundle --release        # App Bundle (Google Play)

# Análise
flutter analyze                          # Analisar código
flutter doctor                           # Verificar setup
```

---

## 📁 Arquivos Importantes

### Arquivo | Descrição | Quando Usar
|---------|-----------|------------|
| **pubspec.yaml** | Dependências | Adicionar packages |
| **lib/main.dart** | Entry point | Modificar inicialização |
| **lib/app/app_widget.dart** | App root | Mudar tema global |
| **lib/app/app_routes.dart** | Rotas | Adicionar novas telas |
| **lib/app/app_controller.dart** | Dependências | Injetar novos serviços |
| **lib/shared/themes/app_theme.dart** | Design | Customizar cores/fonts |
| **lib/modules/auth/** | Autenticação | Modificar login/registro |

---

## 🔐 Segurança

### Boas Práticas
1. Nunca commit `.env` com credenciais reais
2. Use variáveis de ambiente para tudo
3. Implementar code obfuscation
4. Manter dependências atualizadas
5. Testar em múltiplos dispositivos

Leia: [ANDROID_CONFIG.md](ANDROID_CONFIG.md) → "ProGuard Rules"

---

## 🛠 Troubleshooting

### Erro: "Flutter SDK not found"
```bash
flutter doctor                    # Diagnosticar problema
flutter --version               # Verificar instalação
```

### Erro: "Failed to build"
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Erro: "gradle build failed"
Consulte: [ANDROID_CONFIG.md](ANDROID_CONFIG.md) → "Resolving Build Issues"

---

## 📞 Onde Procurar

| Dúvida | Arquivo | Seção |
|--------|---------|-------|
| Como começar? | GETTING_STARTED.md | Top |
| Como fazer deploy? | DEPLOY_GUIDE.md | Top |
| Antes de publicar? | DEPLOY_CHECKLIST.md | Top |
| Android setup? | ANDROID_CONFIG.md | AndroidManifest.xml |
| Extensões úteis? | GETTING_STARTED.md | "Extensões Úteis" |
| Validadores? | GETTING_STARTED.md | "Validators" |
| Rotas? | GETTING_STARTED.md | "Navegação" |
| Estado? | GETTING_STARTED.md | "Gerenciamento de Estado" |

---

## 🎓 Recursos de Aprendizado

### Documentation Oficial
- [Flutter Docs](https://flutter.dev/docs)
- [Dart Docs](https://dart.dev/guides)
- [GetX Doc](https://pub.dev/packages/get)

### Tutoriais
- Clean Architecture com Flutter
- MVVM Pattern explicado
- GetX State Management

### Comunidades
- Flutter Brazil (Telegram/Discord)
- Stack Overflow (tag: flutter)
- GitHub Discussions

---

## ✅ Checklist: Pronto para Deploy?

- [ ] Leu GETTING_STARTED.md
- [ ] Executou quick_start.sh
- [ ] Testou flutter run
- [ ] Entendeu a estrutura
- [ ] Customizou tema/logos
- [ ] Leu DEPLOY_GUIDE.md
- [ ] Leu DEPLOY_CHECKLIST.md
- [ ] Criou certificado signing
- [ ] Configurou Google Play Console
- [ ] Fez upload do app bundle
- [ ] Preencheu metadados
- [ ] Enviou para review

**Quando todos marcados = Pronto para publicar! 🚀**

---

## 📝 Versão da Documentação

| Versão | Data | Mudanças |
|--------|------|----------|
| 1.0.0 | Dez 2024 | Release inicial |

---

## 🎯 Próximo Passo

### Se você é novo no projeto:
👉 **Leia [GETTING_STARTED.md](GETTING_STARTED.md) AGORA**

### Se você quer fazer deploy:
👉 **Leia [DEPLOY_GUIDE.md](DEPLOY_GUIDE.md) AGORA**

### Se você tem dúvida técnica:
👉 **Consulte a tabela "Onde Procurar" acima**

---

## 💬 Suporte Rápido

### Problema | Solução
|----------|---------|
| App não inicia | `flutter clean && flutter pub get` |
| Build falha | Veja ANDROID_CONFIG.md |
| Erro de permissão | Verificar AndroidManifest.xml |
| Token expirado | Token Manager automático |
| App rejeitado Google Play | Veja DEPLOY_CHECKLIST.md |

---

**Desenvolvido com ❤️ usando Flutter**

**Última atualização**: Dezembro 2024

---

## 📍 Mapa Mental da Documentação

```
📚 DOCUMENTAÇÃO
│
├─ 🚀 START HERE
│  ├─ GETTING_STARTED.md (para iniciantes)
│  └─ README_PT.md (visão geral)
│
├─ 🏗️ DESENVOLVIMENTO
│  ├─ PROJECT_SUMMARY.md (técnico)
│  └─ Código em lib/
│
├─ 📱 DEPLOY
│  ├─ DEPLOY_GUIDE.md (passo a passo)
│  ├─ DEPLOY_CHECKLIST.md (validação)
│  └─ deploy.sh (automático)
│
├─ 🔧 CONFIGURAÇÃO
│  ├─ ANDROID_CONFIG.md (Android específico)
│  └─ pubspec.yaml (dependências)
│
└─ 📋 REFERÊNCIA
   ├─ FILES_CREATED.md (lista de arquivos)
   ├─ PROJECT_SUMMARY.md (resumo)
   └─ CONCLUSION.md (conclusão)
```

---

Aproveite! 🎉
