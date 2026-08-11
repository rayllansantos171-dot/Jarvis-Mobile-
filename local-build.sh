#!/bin/bash

# Jarvis Mobile - Local Build Script
# Este script compila o APK localmente

echo "🚀 Iniciando compilação do Jarvis Mobile APK..."
echo ""

# Verificar se gradle wrapper existe
if [ ! -f "./gradlew" ]; then
    echo "❌ Erro: gradlew não encontrado!"
    echo "Certifique-se de estar no diretório raiz do projeto."
    exit 1
fi

# Dar permissão de execução
chmod +x ./gradlew

# Compilar APK debug
echo "📦 Compilando APK Debug..."
./gradlew assembleDebug --stacktrace

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Compilação concluída com sucesso!"
    echo ""
    echo "📱 APK gerado em:"
    echo "   app/build/outputs/apk/debug/app-debug.apk"
    echo ""
    echo "Para instalar em um dispositivo/emulador:"
    echo "   adb install app/build/outputs/apk/debug/app-debug.apk"
else
    echo ""
    echo "❌ Erro na compilação. Verifique os logs acima."
    exit 1
fi
