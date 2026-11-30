# Flutter Form

Aplikasi form pendaftaran (registrasi) menggunakan Flutter dengan tema **Noir Elegance** — dark mode elegan beralaskan near-black dan aksen emas champagne.

## Fitur

- Form registrasi: Nama Lengkap, Email, Kata Sandi, Konfirmasi Kata Sandi
- Validasi real-time:
  - Nama wajib diisi (min. 3 karakter)
  - Format email harus valid
  - Kata sandi minimal 8 karakter dan mengandung huruf + angka
  - Konfirmasi kata sandi harus sama
- Toggle tampil/sembunyikan kata sandi
- Centang persyaratan sebelum submit
- Tombol submit dengan loading state
- Halaman hasil pendaftaran berisi ringkasan data (nama, email, sandi tersamarkan, waktu pendaftaran)
- Tombol **Daftar Lagi** untuk kembali ke formulir kosong
- Layout responsif dengan lebar maksimum 440px, aman untuk keyboard

## Tema Noir Elegance

| Elemen | Nilai |
|---|---|
| Background | `#0A0C10` |
| Surface card | `#161B23` |
| Aksen utama | Emas `#D4AF37` → `#F0D080` |
| Teks | Ivory `#F5F1E8` |
| Heading | Playfair Display |
| Body/input | Inter |

Font dimuat melalui package `google_fonts` (dibutuhkan internet saat runtime; offline akan memakai font fallback).

## Menjalankan Proyek

```bash
flutter pub get
flutter run -d chrome        # atau android / ios / windows / macos
```

Menjalankan test:

```bash
flutter test
```

## Struktur Proyek

```
lib/
├── main.dart                        # Entry point, MaterialApp + tema dark
├── models/
│   └── registration_data.dart       # Model data pendaftaran
├── screens/
│   ├── register_screen.dart         # Halaman form registrasi
│   └── registration_result_screen.dart  # Halaman hasil + ringkasan data
├── theme/
│   └── app_theme.dart               # Palet warna, typography, ThemeData
└── widgets/
    ├── custom_text_field.dart       # TextField dengan glow fokus
    └── primary_button.dart          # Tombol gradient + loading state
```

## Platform

Android, iOS, Web, Windows, macOS.
