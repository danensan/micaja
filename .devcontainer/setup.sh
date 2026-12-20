#!/usr/bin/env bash
set -euo pipefail

echo "==> [1/6] Dependencias del sistema..."
sudo apt-get update -qq
sudo apt-get install -y -qq \
  curl wget git unzip xz-utils zip \
  libglu1-mesa openjdk-21-jdk-headless

echo "==> [2/6] Android SDK command-line tools..."
export ANDROID_SDK_ROOT=/usr/local/android-sdk
sudo mkdir -p "$ANDROID_SDK_ROOT/cmdline-tools"
cd /tmp
wget -q https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip -O cmdline-tools.zip
sudo unzip -q cmdline-tools.zip -d "$ANDROID_SDK_ROOT/cmdline-tools"
sudo mv "$ANDROID_SDK_ROOT/cmdline-tools/cmdline-tools" "$ANDROID_SDK_ROOT/cmdline-tools/latest"
sudo chown -R "$(whoami)":"$(whoami)" "$ANDROID_SDK_ROOT"

echo "==> [3/6] Componentes Android SDK..."
yes | "$ANDROID_SDK_ROOT/cmdline-tools/latest/bin/sdkmanager" --licenses > /dev/null 2>&1 || true
"$ANDROID_SDK_ROOT/cmdline-tools/latest/bin/sdkmanager" \
  "platform-tools" \
  "platforms;android-36" \
  "build-tools;36.0.0" \
  "build-tools;28.0.3" > /dev/null

echo "==> [4/6] Flutter..."
FLUTTER_VERSION="3.27.1"
cd /tmp
wget -q "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" -O flutter.tar.xz
sudo tar xf flutter.tar.xz -C /opt
sudo chown -R "$(whoami)":"$(whoami)" /opt/flutter

echo "==> [5/6] Variables de entorno..."
{
  echo "export ANDROID_SDK_ROOT=$ANDROID_SDK_ROOT"
  echo "export ANDROID_HOME=$ANDROID_SDK_ROOT"
  echo "export PATH=\$PATH:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$ANDROID_SDK_ROOT/platform-tools:/opt/flutter/bin"
} >> ~/.bashrc
export ANDROID_SDK_ROOT
export ANDROID_HOME="$ANDROID_SDK_ROOT"
export PATH="$PATH:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$ANDROID_SDK_ROOT/platform-tools:/opt/flutter/bin"

echo "==> [6/6] Configuración Flutter + verificación..."
flutter config --no-analytics
flutter config --android-sdk "$ANDROID_SDK_ROOT"
yes | flutter doctor --android-licenses > /dev/null 2>&1 || true
flutter precache --android

flutter doctor -v

echo ""
echo "==> Listo. Entorno configurado."