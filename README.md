# Perpustakaan Bintang Kecil

Aplikasi Flutter sederhana untuk mengelola katalog buku, peminjaman, pengembalian, riwayat, dan profil pengguna.

## Menjalankan
```bash
flutter pub get
flutter run -d chrome
```

## Akun demo
- Admin: `admin` / `admin123`
- Anggota: `anggota` / `anggota123`

## Deploy ke GitHub Pages
Repository ini sudah menyertakan GitHub Actions di `.github/workflows/deploy.yml`.
1. Upload seluruh isi folder ini ke repository GitHub dengan branch `main`.
2. Buka **Settings → Pages**.
3. Pada **Build and deployment**, pilih **GitHub Actions**.
4. Buka tab **Actions** dan tunggu workflow **Deploy Flutter Web to GitHub Pages** selesai.
5. Alamat web akan berbentuk `https://USERNAME.github.io/NAMA-REPOSITORY/`.

Catatan: aplikasi awal dibuat dan dijalankan di DartPad. Folder ini adalah struktur proyek Flutter agar source code dapat disimpan di GitHub dan versi web-nya dapat dibangun otomatis melalui GitHub Actions.
