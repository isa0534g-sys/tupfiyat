# TüpFiyat — Termux & GitHub Android APK + Web (PWA)

Tüm tüp markalarının (Aygaz, İpragaz, Ergaz, Asgaz, Habaş, Likitgaz, Pegagaz) Kütahya güncel fiyatlarını, 81 il ortalamasını, WhatsApp ile sipariş gönderimini, sipariş takibini ve Bayi Paneli'ni tek uygulamada toplayan proje.

## 1. GitHub'da Boş Repo Aç
GitHub'da `tupfiyat` adında yeni ve boş bir repository oluştur (README veya lisans ekleme).

## 2. Termux'ta Çalıştır
Zip dosyasını telefonunda `Download` klasörüne indirdikten sonra Termux'u aç ve şu komutları sırayla çalıştır:

```bash
termux-setup-storage
pkg update -y && pkg install -y unzip git
mkdir -p ~/tupfiyat && cd ~/tupfiyat
unzip ~/storage/downloads/tupfiyat-github-termux.zip -d ~/tupfiyat
bash termux-kurulum.sh https://github.com/KULLANICI_ADIN/tupfiyat.git
```

> `git push` sırasında şifre sorarsa GitHub **Personal Access Token** (repo + workflow izinli) girmen gerekir.

## 3. APK İndirme (GitHub Actions)
1. GitHub repo sayfanda **Actions** sekmesine gir.
2. **Android APK Derle** işinin yeşil tik almasını bekle (yaklaşık 3–5 dk).
3. İçine girip **Artifacts → TupFiyat-Android-APK** zip'ini indir, içinden `app-debug.apk` dosyasını telefonuna kur.

## 4. İnsanlara Linkle Sunma (GitHub Pages)
1. GitHub'da **Settings → Pages** bölümüne gir.
2. **Source** seçeneğini **GitHub Actions** yap.
3. **Actions → GitHub Pages Yayınla** tamamlanınca oluşan `https://KULLANICI_ADIN.github.io/tupfiyat/` linkini paylaş. Kullanıcılar tarayıcıdan **Ana Ekrana Ekle** diyerek uygulama gibi de kullanabilir.
