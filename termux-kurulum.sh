#!/data/data/com.termux/files/usr/bin/bash
set -e

echo "=== TüpFiyat Termux -> GitHub Kurulum ==="
if [ -z "$1" ]; then
  echo "Kullanım: bash termux-kurulum.sh https://github.com/KULLANICI/tupfiyat.git"
  exit 1
fi

REPO_URL="$1"

pkg update -y
pkg install -y git

if [ ! -d ".git" ]; then
  git init -b main
fi

git add .
git commit -m "TüpFiyat ilk sürüm" || true
git remote remove origin 2>/dev/null || true
git remote add origin "$REPO_URL"
git push -u origin main

echo ""
echo "Başarılı! Şimdi GitHub reposuna gidip:"
echo "1) Actions sekmesinden 'Android APK Derle' çıktısını (TupFiyat-Android-APK) indir."
echo "2) Settings -> Pages -> Source: 'GitHub Actions' seçerek web sitesini yayınla."
