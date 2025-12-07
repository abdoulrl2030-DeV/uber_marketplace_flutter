# Checklist de Deploy no Google Play

## ✅ Pré-Deploy (Antes de Começar)

### Preparação do Código
- [ ] Clonar repository
- [ ] Executar `flutter clean`
- [ ] Executar `flutter pub get`
- [ ] Executar `flutter pub run build_runner build`
- [ ] Todos os testes passando (`flutter test`)
- [ ] Sem erros de análise (`flutter analyze`)
- [ ] BuilderRunner gerou todos os arquivos necessários

### Configuração de Versão
- [ ] Atualizar versão em `pubspec.yaml`
  ```yaml
  version: 1.0.0+1  # Incrementar versionCode
  ```
- [ ] Atualizar CHANGELOG.md
- [ ] Criar tag de versão no Git

### Segurança
- [ ] Remover logs de debug
- [ ] Remover console.log() ou print() desnecessários
- [ ] Verificar se não há hardcoded secrets
- [ ] Revisar variáveis de ambiente
- [ ] Certificado de signing gerado e seguro

---

## ✅ Build Release

### Compilação
- [ ] Executar `flutter build appbundle --release`
- [ ] Arquivo gerado: `build/app/outputs/bundle/release/app-release.aab`
- [ ] Testar APK: `flutter build apk --release --split-per-abi`
- [ ] APKs gerados e testados em dispositivo real

### Validação
- [ ] Testar app em Android 5.0+ (minSdkVersion)
- [ ] Testar em Android 13+ (targetSdkVersion)
- [ ] Testar em múltiplas resoluções
- [ ] Testar com permissões desabilitadas
- [ ] Performance aceitável

---

## ✅ Preparação do Google Play Console

### 1. Criar/Selecionar App
- [ ] Acessar https://play.google.com/console
- [ ] Criar nova app ou selecionar existente
- [ ] Nome: "Uber Marketplace"
- [ ] Pacote: "com.ubermkt.app"
- [ ] Categoria: "Transporte"

### 2. Informações do App
- [ ] **Descrição breve** (50 caracteres máximo)
  - Exemplo: "Marketplace de caronas e serviços"
- [ ] **Descrição completa** (4000 caracteres máximo)
  - Listar recursos principais
  - Benefícios para usuários passageiros
  - Benefícios para usuários motoristas
- [ ] **Palavras-chave** (até 5)
  - uber, marketplace, carona, motorista, passageiro

### 3. Ícone do App
- [ ] Ícone em PNG 512x512px
- [ ] Sem bordas arredondadas (Android adiciona)
- [ ] Cores vibrantes e claras
- [ ] Cenrado na imagem
- [ ] Upload do ícone

### 4. Screenshots
- [ ] Mínimo 2 screenshots
- [ ] Máximo 8 screenshots
- [ ] Formatos suportados:
  - [ ] Telefone (5.1") - Obrigatório
  - [ ] Tablet (7") - Recomendado
  - [ ] Wearable - Opcional

### 5. Imagem em Destaque
- [ ] Imagem 1024x500px
- [ ] Mostra propósito do app
- [ ] Texto legível em miniatura
- [ ] Upload da imagem

### 6. Vídeo de Promoção (Opcional)
- [ ] YouTube link de vídeo de apresentação

---

## ✅ Classificação de Conteúdo

### Preencher Questionário
- [ ] Violência
- [ ] Conteúdo sexual
- [ ] Linguagem ofensiva
- [ ] Álcool/Tabaco
- [ ] Privacidade e permissões
- [ ] Publicidade

### Resultado
- [ ] Obter classificação (PEGI, ESRB, etc)
- [ ] Aceitar classificação

---

## ✅ Informações de Privacidade

### Política de Privacidade
- [ ] Criar página de política de privacidade
- [ ] Adicionar link no Play Console
- [ ] Descrever coleta de dados
- [ ] Explicar uso de Google Analytics
- [ ] Explicar uso de Firebase
- [ ] LGPD compliance (se Brasil)

### Permissões
- [ ] Justificar cada permissão solicitada
- [ ] AndroidManifest.xml atualizado
- [ ] Permissões do manifesto explicadas

### URLs
- [ ] Website privacidade: https://seu-site.com/privacy
- [ ] Website termos: https://seu-site.com/terms
- [ ] Email suporte: suporte@seu-site.com

---

## ✅ Configuração de Preço e Distribuição

### Preço
- [ ] Grátis (recomendado para MVP)
- [ ] Ou definir preço (USD primeiro)
- [ ] Preços para outros países

### Distribuição
- [ ] Países/Regiões (selecionar todos ou específicos)
- [ ] Brasil selecionado
- [ ] Áreas de restrição (nenhuma)

### Classificação de Público
- [ ] Idade mínima
- [ ] Público-alvo

---

## ✅ Preparar Release

### Upload do App Bundle
- [ ] Ir para "Release" → "Produção"
- [ ] Clicar "Criar novo release"
- [ ] Upload do `app-release.aab`
- [ ] Aguardar processamento (pode demorar)

### Notas da Versão
- [ ] Descrever novas features
- [ ] Listar bug fixes
- [ ] Mencionar melhorias
- [ ] Máximo 500 caracteres

### Exemplo de Notas
```
🎉 Versão 1.0.0 - Lançamento

Recursos principais:
✅ Sistema de autenticação seguro
✅ Interface intuitiva para passageiros
✅ Interface completa para motoristas
✅ Pagamentos seguros
✅ Localização em tempo real

Melhorias:
🔧 Performance otimizada
🔧 Design responsivo
🔧 Melhor tratamento de erros
```

---

## ✅ Checklist de Conformidade

### Google Play Policies
- [ ] Sem conteúdo agressivo
- [ ] Sem malware
- [ ] Sem publicidade enganosa
- [ ] Sem clickbait
- [ ] Permissões legítimas
- [ ] Privacidade dos usuários respeitada
- [ ] Sem violação de copyright

### Funcionalidade
- [ ] App inicia sem erros
- [ ] Login funciona
- [ ] Logout funciona
- [ ] Navegação suave
- [ ] Sem crashes
- [ ] Performance aceitável
- [ ] Offline gracefully (se aplicável)

### UX/UI
- [ ] Navigation bar consistente
- [ ] Botões responsivos
- [ ] Texto legível
- [ ] Contraste adequado
- [ ] Acessibilidade (TalkBack)
- [ ] Orientações (portrait/landscape)

---

## ✅ Revisar e Publicar

### Revisão Final
- [ ] Verificar todas as informações
- [ ] Reler descrições
- [ ] Rever screenshots
- [ ] Confirmar versão correta
- [ ] Confirmar icone correto
- [ ] Verificar links privacidade

### Clique em "Revisar"
- [ ] Sistema verifica
- [ ] Resolve avisos se houver
- [ ] Clique "Iniciar implementação"

### Status
- [ ] Status muda para "Em Review"
- [ ] Tempo: 24-48 horas (geralmente)
- [ ] Receber notificação quando aprovado

---

## ✅ Pós-Launch

### Monitoramento
- [ ] Verificar analytics
- [ ] Monitorar crashes (Firebase Crashlytics)
- [ ] Ler reviews dos usuários
- [ ] Responder reviews
- [ ] Monitore ratings

### Performance
- [ ] Tamanho do app
- [ ] Taxa de instalação
- [ ] Taxa de desinstalação
- [ ] Retenção de usuários
- [ ] Sessões média

### Suporte
- [ ] Criar email de suporte
- [ ] Responder comentários
- [ ] Fixar bugs reportados
- [ ] Preparar update se necessário

---

## ✅ Atualizações Futuras

### Processo Repetido
- [ ] Incrementar versionCode
- [ ] Atualizar CHANGELOG
- [ ] Novo build appbundle
- [ ] Upload no Play Console
- [ ] Novas notas de versão
- [ ] Enviar para review

### Versionamento
```
1.0.0+1  → 1.0.1+2
major.minor.patch+buildNumber

major = mudança grande/incompatível
minor = nova feature compatível
patch = bug fix
buildNumber = incrementa a cada release
```

---

## 📋 Documentos Necessários

Mantenha estes arquivos prontos:

```
📁 uber_marketplace_flutter/
├── DEPLOY_GUIDE.md           ✅ Guia completo
├── ANDROID_CONFIG.md          ✅ Configuração Android
├── GETTING_STARTED.md         ✅ Início rápido
├── pubspec.yaml               ✅ Dependências
├── CHANGELOG.md               ✅ Histórico de versões
├── LICENSE                    ✅ Licença (MIT)
└── README.md                  ✅ Documentação
```

---

## 🚨 Problemas Comuns

### Play Console Não Aceita ABB
```bash
# Verifique versionCode
flutter build appbundle --release --verbose

# Se error, limpe e construa novamente
flutter clean
flutter pub get
flutter build appbundle --release
```

### App Rejeitado por Policy
- Revise os logs de rejeição
- Corrija os problemas identificados
- Envie nova versão (incrementar versionCode)

### Crash ao Iniciar
- Verificar logs no Firebase Crashlytics
- Testar em múltiplos dispositivos Android
- Verificar AndroidManifest
- Verificar permissões

---

## ✨ Dicas Finais

1. **Paciência**: Primeira publicação é mais lenta
2. **Testes**: Teste em múltiplos dispositivos ANTES de publicar
3. **Qualidade**: Screenshots e descrição são cruciais
4. **Suporte**: Responda reviews rapidamente
5. **Updates**: Mantenha app atualizado regularmente
6. **Monitoramento**: Acompanhe analytics e crashes

---

**Status do Checklist**: 

- ⬜ Não Iniciado
- 🟨 Em Progresso
- ✅ Completo
- ❌ Bloqueado

**Data de Início**: ___________
**Data de Publicação**: ___________

---

Última atualização: Dezembro 2024
