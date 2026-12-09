# Uno Fun (proyek APK)

Game kartu Uno untuk 1-4 pemain dalam satu HP. Dibungkus jadi aplikasi Android dengan Capacitor, APK dibuat otomatis oleh GitHub Actions.

## Cara push ke GitHub dan membuat APK

1. Buat repo kosong di GitHub, misalnya `uno-fun`.
2. Dari folder ini jalankan:

       git init
       git add .
       git commit -m "Uno Fun v1.0.0"
       git branch -M main
       git remote add origin https://github.com/USERNAME/uno-fun.git
       git push -u origin main

3. Buat rilis pertama dengan tag:

       git tag v1.0.0
       git push origin v1.0.0

4. Buka tab Actions di repo dan tunggu "Build APK" selesai (sekitar 5-8 menit). APK muncul di halaman Releases dan di Artifacts.
5. Unduh `UnoFun-1.0.0.apk` di HP, buka, lalu izinkan "pasang dari sumber ini".

Untuk membuat APK tanpa tag, buka Actions, pilih Build APK, lalu Run workflow.

## Pemberitahuan update di dalam game

Saat game dibuka (dan tiap 30 menit selama dibuka), game mengecek rilis terbaru di `github.com/USERNAME/uno-fun/releases/latest`. Jika nomor tag lebih baru dari versi yang terpasang, muncul jendela "Pembaruan tersedia" di menu dan strip "Versi baru tersedia" di menu. Saat sedang bermain, muncul notifikasi kecil di atas layar. Tombol Unduh membuka APK terbaru.

Untuk merilis update:

    git add . && git commit -m "Perubahan"
    git push
    git tag v1.0.1
    git push origin v1.0.1

Nama repo dan nomor versi diisi otomatis oleh workflow, tidak perlu diedit. Repo harus publik agar game bisa membaca rilisnya tanpa login.

## Tanda tangan APK

APK ditandatangani dengan `signing/uno-fun.jks` (password `unofun2026`). Kunci yang sama harus dipakai di setiap versi, kalau tidak Android menolak update di atas versi lama. Kunci ini ikut di repo supaya langsung jalan. Untuk dipublikasikan ke Play Store, buat kunci sendiri, simpan di GitHub Secrets, dan jangan commit ke repo publik.

## Ubah ikon atau game

- Ikon: ganti `assets/icon.png` (1024x1024).
- Game: edit `www/index.html`.
- Uji di browser: buka `www/index.html` langsung (pengecekan update nonaktif di sana).
