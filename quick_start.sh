#!/bin/bash

# 🚀 Quick Start Script para Uber Marketplace Flutter

set -e

echo "╔════════════════════════════════════════════════════════╗"
echo "║   🚗 Uber Marketplace Flutter - Quick Start 🚗        ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""

# Cores
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Verificar se está no diretório correto
if [ ! -f "pubspec.yaml" ]; then
    echo -e "${RED}❌ Erro: pubspec.yaml não encontrado!${NC}"
    echo "Certifique-se de estar na raiz do projeto"
    exit 1
fi

echo -e "${BLUE}📁 Diretório: $(pwd)${NC}"
echo ""

# Step 1: Flutter Clean
echo -e "${YELLOW}Step 1: Limpando projeto...${NC}"
flutter clean

# Step 2: Get dependencies
echo ""
echo -e "${YELLOW}Step 2: Instalando dependências...${NC}"
flutter pub get

# Step 3: Build runner
echo ""
echo -e "${YELLOW}Step 3: Gerando código com build_runner...${NC}"
flutter pub run build_runner build --delete-conflicting-outputs

# Step 4: Analyze
echo ""
echo -e "${YELLOW}Step 4: Analisando código...${NC}"
flutter analyze

# Step 5: Check structure
echo ""
echo -e "${YELLOW}Step 5: Validando estrutura...${NC}"
if [ -f "check_structure.sh" ]; then
    bash check_structure.sh | head -30
fi

echo ""
echo -e "${GREEN}✅ Preparação concluída!${NC}"
echo ""
echo -e "${BLUE}Próximos passos:${NC}"
echo ""
echo -e "1️⃣  Executar o app:"
echo -e "   ${YELLOW}flutter run${NC}"
echo ""
echo -e "2️⃣  Executar em release:"
echo -e "   ${YELLOW}flutter run --release${NC}"
echo ""
echo -e "3️⃣  Gerar APK:"
echo -e "   ${YELLOW}flutter build apk --release --split-per-abi${NC}"
echo ""
echo -e "4️⃣  Gerar App Bundle (Google Play):"
echo -e "   ${YELLOW}flutter build appbundle --release${NC}"
echo ""
echo -e "5️⃣  Ler documentação:"
echo -e "   ${YELLOW}cat GETTING_STARTED.md${NC}"
echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}Tudo pronto! Desenvolvido com ❤️  usando Flutter${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════${NC}"
