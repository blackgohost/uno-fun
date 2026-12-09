#!/data/data/com.termux/files/usr/bin/bash
# Build APK Uno Fun langsung di Termux (tanpa Gradle, tanpa Android Studio).
# Pemakaian:  bash build-termux.sh [versi]        contoh: bash build-termux.sh 1.0.1
# Opsional :  UNO_REPO=username/uno-fun bash build-termux.sh 1.0.1   (aktifkan cek update dari GitHub)
set -euo pipefail
cd "$(dirname "$0")"

VERSION="${1:-1.0.0}"
REPO="${UNO_REPO:-}"
CODE="$(date +%y%m%d%H%M)"
CODE=$((10#$CODE % 2000000000))
KS="../signing/uno-fun.jks"
KPASS="unofun2026"
WORK="$HOME/.unofun-build"
API="${ANDROID_JAR:-$WORK/android.jar}"

echo "==> 1/6 Memasang alat yang dibutuhkan"
pkg install -y openjdk-17 aapt2 apksigner ecj dx zip unzip curl
pkg install -y zipalign 2>/dev/null || true

mkdir -p "$WORK"
if [ ! -s "$API" ]; then
  echo "==> Mengunduh android.jar (sekali saja, sekitar 25 MB)"
  TMP="$WORK/platform.zip"
  if curl -fL -o "$TMP" "https://dl.google.com/android/repository/platform-33_r02.zip"; then
    unzip -o -j -q "$TMP" "*/android.jar" -d "$WORK" && rm -f "$TMP"
  else
    curl -fL -o "$API" "https://github.com/Sable/android-platform-jars/raw/master/android-33/android.jar"
  fi
fi
[ -s "$API" ] || { echo "android.jar tidak ditemukan. Taruh manual di $API"; exit 1; }

echo "==> 2/6 Menyiapkan file game (versi $VERSION)"
rm -rf build && mkdir -p build/assets/www build/classes
cp ../www/index.html build/assets/www/index.html
sed -i "s#__APP_VERSION__#$VERSION#g" build/assets/www/index.html
if [ -n "$REPO" ]; then
  sed -i "s#__UPDATE_REPO__#$REPO#g" build/assets/www/index.html
else
  echo "    (UNO_REPO kosong: cek update GitHub dinonaktifkan di build ini)"
fi

echo "==> 3/6 Mengompilasi Java"
ecj -nowarn -bootclasspath "$API" -d build/classes $(find src -name '*.java')

echo "==> 4/6 Membuat classes.dex"
dx --dex --output=build/classes.dex build/classes

echo "==> 5/6 Menyusun APK"
aapt2 compile --dir res -o build/res.zip
aapt2 link -o build/base.apk -I "$API" --manifest AndroidManifest.xml \
  --min-sdk-version 24 --target-sdk-version 29 \
  --version-code "$CODE" --version-name "$VERSION" \
  -A build/assets build/res.zip
(cd build && zip -q base.apk classes.dex)
if command -v zipalign >/dev/null 2>&1; then
  zipalign -p -f 4 build/base.apk build/aligned.apk
else
  cp build/base.apk build/aligned.apk
fi

echo "==> 6/6 Menandatangani APK"
OUT="UnoFun-$VERSION.apk"
apksigner sign --ks "$KS" --ks-pass "pass:$KPASS" --key-pass "pass:$KPASS" --out "$OUT" build/aligned.apk
apksigner verify "$OUT" && echo "Tanda tangan valid."

if [ -d /sdcard/Download ]; then cp "$OUT" /sdcard/Download/ && echo "Salinan: /sdcard/Download/$OUT"; fi
echo
echo "Selesai: $(pwd)/$OUT"
echo "Memasang... (jika diminta, izinkan Termux memasang aplikasi)"
termux-open "$OUT" 2>/dev/null || echo "Buka file APK itu dari aplikasi File untuk memasang."
