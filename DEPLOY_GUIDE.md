# Guia Completo de Deploy no Google Play

## Pré-requisitos

- Flutter SDK 3.13.0 ou superior
- Android SDK
- Java Development Kit (JDK)
- Google Play Developer Account
- Certificado de signing (keystore)

## Passo 1: Preparar o Projeto

### 1.1 Atualizar pubspec.yaml

Verifique se todas as dependências estão atualizadas:

```bash
flutter pub get
flutter pub upgrade
```

### 1.2 Gerar build runner files

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Passo 2: Criar Certificado de Signing

### 2.1 Gerar Keystore

```bash
keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias ubermkt_key
```

Siga as instruções do terminal. Exemplo:
- Keystore password: `sua_senha_segura`
- Key alias: `ubermkt_key`
- Key password: `sua_senha_segura`
- Informações da empresa

### 2.2 Configurar Signing no Flutter

Crie o arquivo `android/key.properties`:

```properties
storePassword=sua_senha_segura
keyPassword=sua_senha_segura
keyAlias=ubermkt_key
storeFile=key.jks
```

## Passo 3: Configurar Android App Bundle

### 3.1 Atualizar `pubspec.yaml` com versão correta

```yaml
version: 1.0.0+1
```

### 3.2 Configurar `android/app/build.gradle`

Verifique as configurações:

```gradle
android {
    compileSdkVersion 34
    
    defaultConfig {
        applicationId "com.ubermkt.app"
        minSdkVersion 21
        targetSdkVersion 34
        versionCode 1
        versionName "1.0.0"
    }
    
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile file(keystoreProperties['storeFile'])
            storePassword keystoreProperties['storePassword']
        }
    }
    
    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
        }
    }
}
```

## Passo 4: Build e Release

### 4.1 Build APK (para testes)

```bash
flutter build apk --release --split-per-abi
```

Arquivos gerados:
- `build/app/outputs/apk/release/app-arm64-v8a-release.apk`
- `build/app/outputs/apk/release/app-armeabi-v7a-release.apk`
- `build/app/outputs/apk/release/app-x86_64-release.apk`

### 4.2 Build App Bundle (para Google Play)

```bash
flutter build appbundle --release
```

Arquivo gerado:
- `build/app/outputs/bundle/release/app-release.aab`

## Passo 5: Publicar no Google Play

### 5.1 Acessar Google Play Console

1. Acesse https://play.google.com/console
2. Selecione seu app ou crie um novo

### 5.2 Preparar Informações do App

Na seção "Todas as apps", configure:

- **Nome do app**: Uber Marketplace
- **Descrição**: Marketplace completo para passageiros e motoristas
- **Categoria**: Transporte
- **Classificação de conteúdo**: Preencha o questionário
- **Informações sobre privacidade**: Forneça link para política de privacidade

### 5.3 Adicionar Novo Release

1. Vá para "Release" → "Produção"
2. Clique em "Criar novo release"
3. Faça upload do arquivo `.aab`

### 5.4 Adicionar Screenshots e Descrições

1. **Screenshots**: Adicione no mínimo 2 e máximo 8 por formato
   - Telefone (5.1")
   - Tablet (7")
   - Wearable

2. **Descrição breve**: Até 50 caracteres
   - Exemplo: "Marketplace de caronas e serviços"

3. **Descrição completa**: Até 4000 caracteres
   - Descreva recursos principais
   - Benefícios para usuários

4. **Ícone do app**: 512x512 PNG
5. **Imagem em destaque**: 1024x500 PNG

### 5.5 Configurações de Conteúdo

1. **Classificação de conteúdo**:
   - Preencha o questionário
   - Receba classificação automática

2. **Políticas**:
   - Privacidade
   - Cookies
   - Conformidade com leis

3. **Público-alvo**:
   - Selecione países/regiões
   - Configure preços

## Passo 6: Revisar e Publicar

### 6.1 Checklist Final

- [ ] Versão do app correta
- [ ] Screenshots adicionados
- [ ] Descrições preenchidas
- [ ] Ícone do app (512x512)
- [ ] Política de privacidade
- [ ] Contacto de suporte
- [ ] Copyright

### 6.2 Enviar para Review

1. Clique em "Revisar"
2. Verifique todos os detalhes
3. Clique em "Iniciar implementação"

**Tempo de revisão**: 24-48 horas

## Passo 7: Monitorar e Manter

### 7.1 Monitorar Desempenho

- Acesse "Analytics" > "Visão geral"
- Monitore crashes
- Verifique ratings

### 7.2 Atualizar Versão

Para nova versão:

1. Atualize `version` no `pubspec.yaml`
2. Incremente `versionCode`
3. Execute `flutter build appbundle --release`
4. Faça upload na mesma app

Exemplo:
```yaml
version: 1.0.1+2  # versão 1.0.1, build 2
```

## Passo 8: Otimizações Importantes

### 8.1 Performance

```bash
# Habilitar minificação
flutter build apk --release --obfuscate

# Verificar tamanho do APK
flutter build apk --release --analyze-size
```

### 8.2 Configurar ProGuard

`android/app/proguard-rules.pro`:

```
# Keep custom application classes
-keep class com.ubermkt.** { *; }

# Keep Flutter classes
-keep class io.flutter.** { *; }

# Keep Firebase
-keep class com.google.firebase.** { *; }

# Keep Dio
-keep class io.flutter.plugins.** { *; }
```

## Arquivos Importantes

### AndroidManifest.xml

Verifique em `android/app/src/main/AndroidManifest.xml`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.ubermkt.app">

    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
    <uses-permission android:name="android.permission.CAMERA" />
    <uses-permission android:name="android.permission.RECORD_AUDIO" />

    <application>
        <!-- Sua configuração aqui -->
    </application>
</manifest>
```

## Troubleshooting

### Problema: "Failed to build bundle"

```bash
flutter clean
flutter pub get
flutter build appbundle --release
```

### Problema: "Signing config not found"

Verifique se `android/key.properties` existe e tem as permissões corretas.

### Problema: "App size too large"

1. Habilite minificação
2. Remova assets desnecessários
3. Use dynamic delivery

## Suporte e Recursos

- [Google Play Console Help](https://support.google.com/googleplay/android-developer)
- [Flutter Release Documentation](https://flutter.dev/docs/deployment/android)
- [Android App Security](https://developer.android.com/studio/publish/app-signing)

---

**Versão**: 1.0.0
**Data**: Dezembro 2024
**Mantido por**: Uber Marketplace Team
