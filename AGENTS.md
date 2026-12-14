# Nurtory Mobile

Aplikasi Flutter untuk Android dan iOS. Portfolio pemilik project, memakai backend Supabase yang sudah dipakai versi web.

Baca dulu sebelum menulis kode: `docs/PRD.md`, `docs/ARCHITECTURE.md`, `docs/DATA_MODEL.md`, `docs/DESIGN.md`, `docs/ROADMAP.md`.

## Batasan keras

1. Repo web (`../monitoring-baby-dashboard`) hanya dibaca. Jangan edit, commit, atau ubah branch di sana.
2. Jangan ubah Supabase: tidak ada migrasi, perubahan RLS, trigger, atau Edge Function. Jangan jalankan `supabase db push`.
3. Jika fitur butuh perubahan backend, berhenti dan tanya pemilik project.
4. App memakai project Supabase yang sama dengan web. Login hanya dengan akun contoh sampai sinkronisasi teruji. Jangan pakai akun asli tanpa izin.
5. Jangan commit `env/dev.json`, `env/prod.json`, service role key, atau data anak yang asli.

## Aturan kode

- Widget Material diimpor dari `package:material_ui/material_ui.dart`, mengikuti template Flutter 3.50.
- UI membaca Drift, bukan Supabase langsung.
- Folder `domain/` adalah Dart murni: tanpa impor Flutter, Supabase, atau Drift.
- Waktu sekarang diambil lewat provider, bukan `DateTime.now()` langsung di fitur.
- Tanggal dan jam catatan adalah waktu lokal. Jangan diubah ke UTC.
- Aturan bisnis baru atau yang dipindahkan dari web wajib punya unit test.
- Kode, nama test, dan komentar memakai bahasa Inggris. Dokumen di `docs/` memakai bahasa Indonesia.

## Cara kerja

- Kerjakan bagian kecil dengan satu tujuan, lalu jelaskan alasannya. Pemilik project me-review sebelum lanjut.
- Fitur Popok ditulis sendiri oleh pemilik project. Bantu review, jangan menuliskannya kecuali diminta.

## Perintah

```bash
flutter run --dart-define-from-file=env/dev.json
dart format .
flutter analyze
flutter test
```
