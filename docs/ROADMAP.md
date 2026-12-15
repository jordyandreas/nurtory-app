# Roadmap

Setiap fase selesai jika semua kotaknya tercentang dan CI hijau. Satu fase dibagi menjadi beberapa perubahan kecil yang bisa di-review satu per satu.

## Fase 0: Persiapan

- [x] Lima dokumen di folder ini disetujui
- [x] Flutter 3.50.1 terpasang; app kosong berjalan di emulator Android dan simulator iOS
- [x] Project dibuat (nama package `nurtory`), dengan lint dan `.gitignore`
- [x] `AGENTS.md` berisi batasan dari PRD bagian 3
- [x] Akun contoh didaftarkan lewat web dengan data fiktif, dan `env/dev.json` diisi
- [x] Repo GitHub public dan CI berjalan

**Selesai jika:** app kosong berjalan di emulator Android dan simulator iOS.

## Fase 1: Fondasi

- [x] Tema, font, dan komponen dasar
- [x] Dua bahasa
- [x] Login, daftar, keluar, dan sesi tersimpan
- [x] Navigasi lima tab
- [x] Redirect ke login jika belum ada sesi

**Selesai jika:** pengguna bisa login, menutup app, lalu membukanya lagi tanpa login ulang.

## Fase 2: Susu dari ujung ke ujung

Fase terpenting, karena polanya dipakai semua fitur lain.

- [x] Domain: model, validasi, ringkasan, beserta test
- [x] Fixture JSON dari versi web dan test kesesuaian
- [x] Drift: tabel Susu dan antrean
- [x] Sinkronisasi: kirim, beserta test
- [x] Sinkronisasi: tarik, beserta test
- [ ] Sinkronisasi diaktifkan dan dicoba dengan akun contoh
- [x] Form catat susu, beserta test widget
- [x] Layar: catatan terakhir, ringkasan, dan riwayat per hari
- [x] Ubah, hapus, dan bagikan ke WhatsApp
- [x] Peringatan keluar akun saat masih ada catatan yang belum terkirim
- [ ] Ringkasan 7 hari, 30 hari, dan tanggal bebas, beserta grafik

**Selesai jika:** catatan dibuat saat mode pesawat, terkirim setelah online, dan terbaca benar di web dengan akun contoh.

## Fase 3: Fitur inti

- [ ] Popok (**dikerjakan sendiri oleh pemilik project**, mengikuti pola Susu)
- [ ] Pompa
- [ ] Tidur, termasuk lewat tengah malam dan lupa mencatat bangun
- [ ] Profil anak
- [ ] Home: ringkasan, catat cepat, linimasa
- [ ] Bagikan ke WhatsApp

**Selesai jika:** aktivitas satu hari penuh bisa dicatat tanpa membuka web.

## Fase 4: Fitur unggulan

- [ ] Pertumbuhan dan grafik WHO dengan `CustomPainter`
- [ ] Pengingat susu dan pompa dengan notifikasi lokal
- [ ] Tampilan status sinkronisasi dan penanganan gagal kirim
- [ ] Uji kinerja dengan 10.000 catatan di database lokal, tanpa mengirimnya ke server

**Selesai jika:** semua fitur v1.0 di PRD berfungsi di Android dan iOS.

## Fase 5: Kemasan portfolio

- [ ] README bahasa Inggris: masalah, screenshot, GIF, diagram, keputusan teknis, cara menjalankan
- [ ] Putuskan bentuk demo publik: akun demo yang dibagikan akan berada di backend asli
- [ ] APK di GitHub Releases
- [ ] Cek seluruh riwayat git: tidak ada kunci, data anak, atau data pribadi

**Selesai jika:** orang lain bisa mencoba app dan memahami kodenya tanpa bantuan. **Mulai melamar di titik ini.**

## Setelah v1.0

- **v1.1:** Makanan, Kesehatan, Potty, Milestone, Vaksin, perayaan umur, pengaturan preset ml
- **v1.2:** mode Kehamilan
- **Rilis ke store:** putuskan fitur hapus akun (butuh perubahan backend), buat kebijakan privasi, siapkan akun developer

## Cara kerja

1. Tiap perubahan kecil dan punya satu tujuan.
2. Alasan keputusan dijelaskan sebelum kode dilanjutkan.
3. Pemilik project me-review dan bisa menjelaskan ulang sebelum lanjut.
4. Perubahan keputusan dicatat di dokumen ini atau `ARCHITECTURE.md`.

### Pertanyaan yang harus bisa dijawab saat interview

- Kenapa Riverpod, dan bagaimana provider diganti saat test?
- Kenapa UI membaca Drift, bukan Supabase?
- Apa yang terjadi jika dua perangkat mengubah catatan yang sama?
- Bagaimana mencegah sinkronisasi menghapus data saat koneksi putus?
- Kenapa tidur disimpan sebagai dua kejadian, bukan satu sesi?
