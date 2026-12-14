# PRD: Nurtory Mobile

Status: disetujui · 14 Desember 2026

## 1. Ringkasan

Nurtory mencatat perjalanan anak, dari kehamilan sampai balita. Versi web sudah berjalan (Next.js + Supabase). Project ini membuat versi Android dan iOS dengan Flutter, memakai backend yang sama.

**Tujuan utama:** portfolio untuk melamar sebagai Flutter developer.
**Tujuan produk:** orang tua bisa mencatat dengan satu tangan dalam beberapa detik, termasuk saat tidak ada internet.

## 2. Pengguna

| Pengguna | Kebutuhan |
|---|---|
| Orang tua bayi | Mencatat susu, popok, pompa, dan tidur dengan cepat, sering kali malam hari |
| Orang tua balita | Melihat pertumbuhan dan riwayat |
| Perekrut | Mencoba app lewat akun demo dan membaca kodenya |

## 3. Batasan

1. Repo web (`monitoring-baby-dashboard`) hanya dibaca, tidak diedit.
2. Tidak ada perubahan Supabase dari project ini: tabel, RLS, trigger, maupun Edge Function.
3. Data yang ditulis app harus tetap terbaca benar di web. Formatnya ada di [DATA_MODEL.md](DATA_MODEL.md).
4. Fitur yang butuh perubahan backend harus ditanyakan dulu ke pemilik project.
5. App memakai project Supabase yang sama dengan web. Sampai sinkronisasi selesai dan teruji, login di app hanya dengan akun contoh berisi data fiktif, bukan akun asli.

## 4. Cakupan rilis

### v1.0: versi portfolio

- Login, daftar, keluar
- Profil anak
- Susu, Popok, Pompa, Tidur: catat, ubah, hapus, riwayat, ringkasan
- Home: ringkasan hari ini, catat cepat, linimasa per hari
- Pertumbuhan dengan kurva WHO
- Mode offline dengan sinkronisasi
- Pengingat susu dan pompa lewat notifikasi lokal
- Bahasa Indonesia dan Inggris
- Bagikan catatan ke WhatsApp

### v1.1: fitur Anak lainnya

Makanan, Kesehatan, Potty, Milestone, Vaksin, perayaan umur, preset ml.

### v1.2: mode Kehamilan

Profil kehamilan, Vitamin, Baby Plus, Air minum, Tendangan, dan tombol ganti mode.

### Tidak dikerjakan

- Satu data untuk beberapa akun (butuh perubahan skema)
- Hapus akun di dalam app (butuh fungsi server; wajib diputuskan sebelum rilis ke store)
- Push notification dari server (di web juga sedang dimatikan)
- Tampilan tablet, web, dan dark mode
- Form masukan dan changelog dari versi web

## 5. Aturan fitur v1.0

Aturan di bagian ini diambil dari kode web. Semua catatan punya tanggal dan jam, dengan nilai awal waktu sekarang.

### 5.1 Akun

- Login memakai email dan kata sandi. Kata sandi minimal 6 karakter.
- Jika Supabase meminta konfirmasi email, tampilkan pesan untuk mengecek email.
- Keluar hanya berlaku di perangkat ini.
- Jika masih ada catatan yang belum terkirim, app memperingatkan sebelum keluar.

### 5.2 Profil anak

- Wajib: nama, jenis kelamin (`girl`, `boy`, `not-yet`), tanggal lahir. Tanggal lahir tidak boleh di masa depan.
- Umur ditampilkan dalam hari (di bawah 31 hari), lalu bulan dan hari (di bawah 24 bulan), lalu tahun dan bulan.
- Pengaturan pelacakan makanan dan popok/potty tetap disimpan. Di v1.0 nilainya dipertahankan, tetapi belum bisa diubah.

### 5.3 Susu

| Jenis | Isian | Batas |
|---|---|---|
| ASI botol (default), sufor | Jumlah ml | 1 sampai 2000 |
| ASI langsung | Sisi (kiri, kanan, keduanya) dan durasi | 1 sampai 240 menit |

- Preset durasi: 5, 10, 15, 20, 30, 45 menit.
- Preset ml: dari `user_settings`, atau bawaan 30, 45, 50, 60, 70, 90, 120, 180, 240.
- Ringkasan: jumlah sesi, total ml, rata-rata ml per botol, total menit menyusu.

### 5.4 Pompa

- Isian ml dari 0 sampai 2000. Nilai 0 sah, tetapi kosong tidak.
- Ringkasan: jumlah sesi, total ml, rata-rata ml.

### 5.5 Popok

- Jenis: pipis (default), pup, keduanya.
- Untuk pup atau keduanya, jumlah wajib dipilih (sedikit, sedang, banyak). Warna dan tekstur punya nilai awal kuning dan lembut.
- Untuk pipis saja, warna, tekstur, dan jumlah tidak disimpan.
- `keduanya` dihitung sebagai satu pipis dan satu pup.

### 5.6 Tidur

Tidur disimpan sebagai dua kejadian terpisah: mulai tidur dan bangun. Durasi dihitung, tidak disimpan.

- Catatan tidak boleh di masa depan (toleransi satu menit).
- Bangun dipasangkan dengan mulai tidur terakhir sebelumnya, selama tidak ada catatan bangun lain di antaranya.
- Pasangan dengan jarak 0 menit atau lebih dari 24 jam diabaikan.
- Tidur yang melewati tengah malam dibagi ke dua hari.
- Jika catatan terakhir adalah mulai tidur, anak dianggap sedang tidur dan durasinya terus berjalan di layar.
- Setelah 14 jam, app menanyakan apakah catatan bangun terlupa, dan durasi berjalan tidak lagi dihitung.

### 5.7 Home

- Sapaan sesuai jam, kartu profil, pertumbuhan terakhir, ringkasan hari ini, dan jadwal berikutnya.
- Tombol catat cepat untuk Susu, Popok, Pompa, dan Tidur.
- Linimasa per tanggal, terbaru di atas, dengan filter jenis. Tiap baris bisa diubah, dihapus (dengan konfirmasi), dan dibagikan.
- Linimasa hanya menampilkan jenis catatan yang sudah didukung versi app.

### 5.8 Pertumbuhan

- Isian berat (gram), panjang (cm), lingkar kepala (cm). Minimal satu terisi dan lebih dari 0.
- Satu baris per tanggal. Catatan baru di tanggal yang sama hanya mengisi kolom yang diisi.
- Tampilkan selisih dari pengukuran sebelumnya.
- Grafik WHO menampilkan persentil 3, 15, 50, 85, 97 untuk umur 0 sampai 5 tahun (1826 hari).
- Grafik WHO butuh jenis kelamin `boy` atau `girl`. Untuk `not-yet`, tampilkan pesan untuk melengkapi jenis kelamin, sama seperti di web.
- Grafik adalah informasi, bukan diagnosis. Layar mencantumkan keterangan ini.

### 5.9 Ringkasan dan riwayat

- Rentang: satu hari, 7 hari, 30 hari, atau tanggal bebas.
- Memilih tanggal di riwayat juga mengubah ringkasan ke hari itu.

### 5.10 Pengingat

- Susu dan pompa punya sakelar dan interval 1 menit sampai 24 jam (default 2 jam, mati).
- Waktu berikutnya = catatan terakhir + interval.
- Untuk susu, hitungan dimulai dari botol terakhir. Tiap sesi menyusu langsung setelahnya menambah 20 menit. Jika tidak ada botol sama sekali, hitungan dimulai dari sesi menyusu terakhir tanpa tambahan.
- Notifikasi dijadwalkan ulang setiap catatan atau pengaturan berubah.
- Izin notifikasi diminta saat pengguna menyalakan pengingat, bukan saat app pertama dibuka.
- Batasan: catatan dari web atau perangkat lain baru memengaruhi notifikasi setelah app tersinkron.

### 5.11 Offline (baru, tidak ada di web)

- Semua layar v1.0 bisa dibuka dan dipakai tanpa internet setelah login dan sinkronisasi pertama.
- Catatan yang belum terkirim punya tanda, dan terkirim otomatis saat online.
- Jika pengiriman ditolak server, catatan tidak hilang. App menampilkan pilihan coba lagi atau hapus.

## 6. Kualitas

| Aspek | Target |
|---|---|
| Kecepatan | Catatan muncul di layar seketika, tanpa menunggu server |
| Aksesibilitas | Target sentuh minimal 48 dp, label pembaca layar, teks bisa diperbesar |
| Privasi | Tidak ada data anak di log, analytics, atau repo |
| Platform | Batas versi Android dan iOS mengikuti Flutter dan plugin saat project dibuat |

## 7. Kriteria berhasil

- Catatan dari app terbaca benar di web, dan sebaliknya.
- Hasil hitungan Dart sama dengan versi web untuk data uji yang sama.
- App bisa dicoba lewat APK dan akun demo dalam waktu kurang dari 5 menit.
- CI hijau: format, analyze, dan test.

## 8. Keputusan

| Keputusan | Status |
|---|---|
| Android dan iOS saja | Disetujui |
| Riverpod | Disetujui |
| Repo baru, backend tidak diubah | Disetujui |
| Mode Anak dulu, Kehamilan di v1.2 | Disetujui |
| Offline masuk v1.0 | Disetujui |
| Nama repo `nurtory-app`, app ID `com.jordyandreas.nurtory` | Disetujui |
