# Build APK di Termux

1. Pasang Termux dari F-Droid (versi Play Store sudah usang).
2. Di Termux:

       termux-setup-storage
       cp ~/storage/downloads/UnoFun-project.zip ~
       unzip UnoFun-project.zip -d unofun
       cd unofun/termux
       bash build-termux.sh 1.0.0

   Dengan pengecekan update dari GitHub (ganti dengan nama repo-mu, harus publik):

       UNO_REPO=username/uno-fun bash build-termux.sh 1.0.0

3. Hasilnya `UnoFun-1.0.0.apk` di folder itu dan di folder Download. Termux akan membuka pemasang Android.

Build pertama perlu internet (memasang alat dan mengunduh android.jar sekitar 25 MB). Build berikutnya cepat.

Catatan:
- Kunci tanda tangan sama dengan build GitHub Actions (`signing/uno-fun.jks`), jadi APK dari Termux bisa dipasang di atas APK dari GitHub dan sebaliknya, selama nomor versinya lebih tinggi.
- Untuk update: naikkan versi, misal `bash build-termux.sh 1.0.1`.
- Jika `pkg install` gagal, jalankan `pkg update` lalu ulangi.
