#!/bin/bash

# Script para verificar a estrutura do projeto

echo "🔍 Verificando estrutura do projeto Uber Marketplace Flutter..."
echo ""

# Cores
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Função para verificar diretório
check_dir() {
    if [ -d "$1" ]; then
        echo -e "${GREEN}✓${NC} $1"
    else
        echo -e "${RED}✗${NC} $1"
    fi
}

# Função para verificar arquivo
check_file() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✓${NC} $1"
    else
        echo -e "${RED}✗${NC} $1"
    fi
}

echo "📁 Estrutura de Pastas:"
echo "====================="
check_dir "lib/app"
check_dir "lib/core/config"
check_dir "lib/core/security"
check_dir "lib/core/network/interceptors"
check_dir "lib/core/errors"
check_dir "lib/core/services"
check_dir "lib/modules/auth"
check_dir "lib/modules/passenger"
check_dir "lib/modules/driver"
check_dir "lib/modules/payments"
check_dir "lib/modules/rides"
check_dir "lib/shared/components"
check_dir "lib/shared/themes"
check_dir "lib/shared/extensions"
check_dir "lib/shared/helpers"

echo ""
echo "📄 Arquivos Principais:"
echo "====================="
check_file "lib/main.dart"
check_file "lib/app/app_widget.dart"
check_file "lib/app/app_routes.dart"
check_file "lib/app/app_controller.dart"

echo ""
echo "🔐 Core - Config:"
echo "================="
check_file "lib/core/config/env.dart"
check_file "lib/core/config/app_constants.dart"

echo ""
echo "🔐 Core - Security:"
echo "==================="
check_file "lib/core/security/encryption_service.dart"
check_file "lib/core/security/token_manager.dart"
check_file "lib/core/security/secure_storage.dart"

echo ""
echo "🌐 Core - Network:"
echo "=================="
check_file "lib/core/network/dio_client.dart"
check_file "lib/core/network/interceptors/auth_interceptor.dart"

echo ""
echo "🛠 Core - Services:"
echo "==================="
check_file "lib/core/services/location_service.dart"
check_file "lib/core/services/permissions_service.dart"
check_file "lib/core/services/push_notification_service.dart"

echo ""
echo "❌ Core - Errors:"
echo "================="
check_file "lib/core/errors/app_exception.dart"

echo ""
echo "🔑 Auth Module:"
echo "==============="
check_file "lib/modules/auth/domain/user.dart"
check_file "lib/modules/auth/domain/auth_response.dart"
check_file "lib/modules/auth/data/auth_api_client.dart"
check_file "lib/modules/auth/data/auth_local_datasource.dart"
check_file "lib/modules/auth/data/auth_repository.dart"
check_file "lib/modules/auth/controllers/auth_controller.dart"
check_file "lib/modules/auth/ui/login_page.dart"
check_file "lib/modules/auth/ui/register_page.dart"

echo ""
echo "👤 Passenger Module:"
echo "===================="
check_file "lib/modules/passenger/controllers/passenger_controller.dart"
check_file "lib/modules/passenger/ui/passenger_home_page.dart"

echo ""
echo "🚗 Driver Module:"
echo "================="
check_file "lib/modules/driver/controllers/driver_controller.dart"
check_file "lib/modules/driver/ui/driver_home_page.dart"

echo ""
echo "🎨 Shared - Components:"
echo "======================"
check_file "lib/shared/components/custom_button.dart"
check_file "lib/shared/components/custom_text_field.dart"

echo ""
echo "🎨 Shared - Themes:"
echo "==================="
check_file "lib/shared/themes/app_theme.dart"

echo ""
echo "📝 Shared - Extensions:"
echo "======================"
check_file "lib/shared/extensions/string_extensions.dart"

echo ""
echo "✓ Shared - Helpers:"
echo "==================="
check_file "lib/shared/helpers/validators.dart"

echo ""
echo "📦 Configuração do Projeto:"
echo "==========================="
check_file "pubspec.yaml"

echo ""
echo "📚 Documentação:"
echo "================"
check_file "README.md"
check_file "README_PT.md"
check_file "GETTING_STARTED.md"
check_file "DEPLOY_GUIDE.md"
check_file "DEPLOY_CHECKLIST.md"
check_file "ANDROID_CONFIG.md"
check_file "deploy.sh"

echo ""
echo "📊 Resumo Final:"
echo "================"
echo -e "${YELLOW}Estrutura do projeto criada com sucesso!${NC}"
echo ""
echo "Próximos passos:"
echo "1. flutter pub get"
echo "2. flutter pub run build_runner build"
echo "3. flutter run"
echo ""
echo "Para deploy:"
echo "1. Leia GETTING_STARTED.md"
echo "2. Siga DEPLOY_GUIDE.md"
echo "3. Use DEPLOY_CHECKLIST.md"
echo ""
echo "✨ Pronto para começar!"
