#!/bin/bash

# Script de build e deploy para Google Play
# Uso: ./deploy.sh <versao> <build_number>

set -e

VERSION=${1:-"1.0.0"}
BUILD_NUMBER=${2:-"1"}

echo "🚀 Iniciando build do Uber Marketplace"
echo "📦 Versão: $VERSION"
echo "🔢 Build Number: $BUILD_NUMBER"

# Limpar build anterior
echo "🧹 Limpando build anterior..."
flutter clean

# Baixar dependências
echo "📥 Baixando dependências..."
flutter pub get

# Gerar código
echo "⚙️  Gerando código..."
flutter pub run build_runner build --delete-conflicting-outputs

# Build APK para testes
echo "📱 Compilando APK..."
flutter build apk --release --split-per-abi

# Build App Bundle para Google Play
echo "📦 Compilando App Bundle..."
flutter build appbundle --release

# Exibir caminho dos arquivos
echo ""
echo "✅ Build concluído com sucesso!"
echo ""
echo "📁 Arquivos gerados:"
echo "   APK: build/app/outputs/apk/release/"
echo "   App Bundle: build/app/outputs/bundle/release/app-release.aab"
echo ""
echo "🎯 Próximos passos:"
echo "   1. Faça upload do app-release.aab no Google Play Console"
echo "   2. Configure as imagens, descrição e outros metadados"
echo "   3. Envie para review"
echo ""
echo "⏱️  Tempo de review: 24-48 horas"
