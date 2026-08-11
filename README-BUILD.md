# 📱 Jarvis Mobile - Guia de Compilação

## 🔨 Como Compilar o APK

### Opção 1: Compilação Automática (GitHub Actions) ✅ RECOMENDADO

A compilação acontece automaticamente quando você faz push para a branch `build-apk`:

1. **O workflow será executado automaticamente**
2. **Acesse:** `https://github.com/rayllansantos171-dot/Jarvis-Mobile-/actions`
3. **Baixe o APK dos artifacts** ou da seção de Releases

#### Passos:
```bash
# 1. Clone o repositório
git clone https://github.com/rayllansantos171-dot/Jarvis-Mobile-.git
cd Jarvis-Mobile-

# 2. Faça checkout na branch build-apk
git checkout build-apk

# 3. Faça um commit vazio para disparar o workflow
git commit --allow-empty -m "Trigger APK build"
git push origin build-apk

# 4. Aguarde a compilação (2-5 minutos)
# 5. Vá para Actions > Build Android APK > Artifacts
```

---

### Opção 2: Compilação Local

**Pré-requisitos:**
- [Android Studio](https://developer.android.com/studio)
- JDK 17+ instalado
- Android SDK com API 34+

#### Passos:

```bash
# 1. Extrair o projeto (se estiver em ZIP)
unzip JarvisMobile-para-upload.zip
cd JarvisMobile-para-upload

# 2. Dar permissão ao Gradle
chmod +x gradlew

# 3. Compilar Debug APK
./gradlew assembleDebk

# 4. O APK estará em:
# app/build/outputs/apk/debug/app-debug.apk
```

**Ou use o script:**
```bash
chmod +x local-build.sh
./local-build.sh
```

---

## 📥 Instalando o APK

### Via ADB (Android Debug Bridge):
```bash
adb install app/build/outputs/apk/debug/app-debug.apk
```

### Via Android Studio:
1. Abra Android Studio
2. Vá para **Build → Select Build Variant → Debug**
3. Clique em **Run → Run 'app'**

---

## 📊 Estrutura do Projeto

```
JarvisMobile-para-upload/
├── app/
│   ├── src/main/
│   │   ├── java/com/jarvis/mobile/
│   │   │   ├── ai/          (AI Chat, JarvisAI)
│   │   │   ├── ui/          (Activities, Adapters)
│   │   │   ├── service/     (Voice, Detection)
│   │   │   ├── features/    (Reminder, WebSearch)
│   │   │   ├── tv/          (Roku Controller)
│   │   │   └── detection/   (Palm Detection)
│   │   └── res/             (Layouts, Drawables, Strings)
│   └── build.gradle.kts
├── build.gradle.kts
├── settings.gradle.kts
└── gradle.properties
```

---

## 🚀 Funcionalidades Principais

- ✅ Chat com IA (JarvisAI)
- ✅ Reconhecimento de Voz
- ✅ Detector de Palma
- ✅ Seletor de Aplicativos
- ✅ Gerenciador de Lembretes
- ✅ Busca na Web
- ✅ Controle de TV Roku

---

## ⚠️ Solução de Problemas

### "Gradle Build Failed"
```bash
# Limpar cache e reconstruir
./gradlew clean
./gradlew assembleDebug --stacktrace
```

### "Java Version Mismatch"
```bash
# Verificar versão do Java
java -version

# Deve ser JDK 17 ou superior
```

### "SDK Not Found"
1. Abra Android Studio
2. Vá para **Tools → SDK Manager**
3. Instale **API Level 34** e acima

---

## 📝 Notas Importantes

- **Debug APK**: Sem assinatura, apenas para teste
- **Release APK**: Requer configuração de keystore
- **Tamanho esperado**: ~15-25 MB (pode variar)
- **API mínima**: Android 8.0+ (API 26)

---

## 🔗 Links Úteis

- [GitHub Actions Docs](https://docs.github.com/en/actions)
- [Android Gradle Docs](https://developer.android.com/studio/build)
- [Kotlin Android Docs](https://developer.android.com/kotlin)

---

**Precisa de ajuda? Abra uma issue no repositório! 🎯**
