# Arsitektur

Status: draft untuk review

## 1. Prinsip

1. **Database lokal adalah sumber data untuk UI.** Layar tidak pernah membaca Supabase langsung.
2. **Aturan bisnis adalah Dart murni.** Tidak mengimpor Flutter, Supabase, atau Drift, jadi mudah dites.
3. **Dikelompokkan per fitur**, bukan per jenis file.
4. **Abstraksi hanya jika dipakai.** Tidak ada kelas use case yang cuma meneruskan panggilan ke repository.

## 2. Library

| Kebutuhan | Pilihan | Alasan |
|---|---|---|
| State dan dependency injection | Riverpod (dengan code generation) | Pilihan pemilik project; mudah di-override saat test |
| Navigasi | `go_router` | Deep link, redirect login, dan tab yang menyimpan state |
| Backend | `supabase_flutter` | Backend yang sudah ada |
| Database lokal | Drift (SQLite) | Query reaktif, transaksi, dan migrasi yang bisa dites |
| Model | `freezed` | Immutable, `copyWith`, dan union type |
| Notifikasi | `flutter_local_notifications` | Pengingat tanpa server |
| Grafik | `CustomPainter` | Kurva WHO cukup khusus, dan menunjukkan kemampuan menggambar sendiri |
| Bahasa | `flutter_localizations` + ARB | Cara resmi Flutter |
| Preferensi | `shared_preferences` | Bahasa dan pilihan kecil |

Versi library ditentukan saat project dibuat, lalu dikunci di `pubspec.lock`.

## 3. Struktur folder

```
lib/
├── main.dart
├── app/                  # MaterialApp, router, tema
├── core/
│   ├── database/         # tabel Drift dan migrasi
│   ├── sync/             # antrean kirim dan tarik data
│   ├── supabase/         # client dan mapper umum
│   ├── time/             # jam yang bisa diganti saat test
│   ├── logs/             # tanggal-jam catatan, jarak antar sesi, preset ml
│   └── widgets/          # komponen bersama
├── features/
│   ├── auth/
│   ├── child_profile/
│   ├── feed/
│   │   ├── domain/       # FeedEntry, aturan, ringkasan
│   │   ├── data/         # repository, DAO, mapper
│   │   └── presentation/ # layar, form, controller
│   ├── diaper/
│   ├── pump/
│   ├── sleep/
│   ├── growth/
│   ├── reminders/
│   └── home/
└── l10n/                 # app_id.arb, app_en.arb
```

Arah ketergantungan: `presentation → domain ← data`. Fitur `home` boleh membaca domain fitur lain, tetapi tidak sebaliknya.

## 4. Alur data

```
Simpan catatan
  Form → Controller → Repository
           └─ satu transaksi Drift: tulis catatan + tambah ke antrean
  Drift stream → provider → layar langsung berubah

Sinkronisasi (latar belakang)
  Antrean → Supabase → hapus dari antrean
  Supabase → ambil semua halaman → cocokkan → Drift
```

## 5. Sinkronisasi

### Kondisi backend

- `id` catatan dibuat di klien (UUID), jadi pengiriman ulang dengan `upsert` aman.
- Tabel log tidak punya `updated_at` atau penanda hapus. Server tidak bisa memberi tahu apa yang berubah sejak sinkronisasi terakhir.

### Desain

**Kirim (push)**
1. Antrean dikirim berurutan. Beberapa perubahan pada catatan yang sama digabung jadi yang terakhir.
   - Antrean tidak menyimpan isi catatan. Yang dikirim adalah isi baris lokal saat itu.
   - Perubahan baru selalu mendapat nomor baru. Setelah kirim berhasil, yang dihapus hanya nomor yang tadi dikirim, jadi perubahan yang dibuat saat pengiriman berjalan tetap ada di antrean.
2. Simpan memakai `upsert`, hapus memakai `delete` berdasarkan `id`.
3. Gangguan jaringan atau server: coba lagi setelah 2 detik, lalu jedanya dilipatgandakan sampai paling lama 5 menit. Jeda ini hanya di memori, jadi membuka ulang app langsung mencoba lagi. Begitu HP kembali punya jaringan, app juga langsung mencoba lagi tanpa menunggu jeda (`connectivity_plus`). Sinyal ini hanya pemicu: punya jaringan belum tentu server bisa dihubungi, jadi kalau gagal, jeda tetap berlaku.
4. Ditolak server (misalnya melanggar aturan tabel): simpan alasannya, lanjutkan antrean, dan tampilkan ke pengguna. Catatan itu dikirim lagi setelah diubah.
5. Sesi habis: hentikan antrean sampai pengguna login lagi. Sebelum setiap kiriman, app memastikan akun yang login adalah pemilik catatan.

**Tarik (pull)**
1. Ambil semua baris per halaman, urut `id`. Halaman berikutnya dimulai setelah `id` terakhir, bukan dengan melewati sejumlah baris. Jadi baris yang dihapus di tengah proses tidak membuat baris lain terlewat, lalu salah dianggap terhapus. Urutan tampilan diatur oleh query lokal.
2. Lanjutkan sampai mendapat halaman kosong. Halaman yang tidak penuh belum tentu yang terakhir, karena Supabase membatasi jumlah baris per respons (bawaan 1000).
3. Setelah **semua** halaman berhasil, cocokkan dalam satu transaksi: tambah atau ubah baris dari server, dan hapus baris lokal yang tidak ada lagi di server.
4. Baris yang masih ada di antrean tidak disentuh.
5. Jika satu halaman gagal, tidak ada baris lokal yang dihapus.
6. Sesi dicek lagi setelah setiap respons. Tanpa sesi, RLS menjawab dengan nol baris, bukan error, dan itu akan terlihat seperti semua catatan terhapus.
7. Kirim dan tarik tidak pernah berjalan bersamaan, dan kirim selalu lebih dulu. Catatan yang disimpan dan terkirim saat tarikan berjalan tidak akan ada di halaman yang sudah diambil, lalu salah dianggap terhapus.

**Menambah tabel:** setiap fitur punya `SyncTable` sendiri, yang hanya berisi cara baris itu terlihat di server. Kirim, tarik, antrean, dan percobaan ulang dipakai bersama. Tabel Drift baru masuk lewat migrasi lokal (Pompa di versi 3, Tidur di versi 4), lalu didaftarkan di `sync_providers.dart`. Ini hanya database di HP; tabel di Supabase tidak berubah.

**Kapan berjalan:** saat app dibuka atau kembali aktif, setelah menyimpan, saat koneksi kembali, dan saat layar ditarik ke bawah.

**Konflik:** perubahan yang terakhir sampai di server yang menang. Ini batasan yang disengaja, karena deteksi konflik yang lebih baik butuh kolom baru di backend.

### Pengecualian

- **Pertumbuhan** digabung per tanggal sebelum disimpan. Penggabungan dilakukan di lokal dalam satu transaksi, lalu hasilnya masuk antrean.
- **Profil dan pengaturan** adalah satu baris per akun. Kirim hanya kolom yang dikelola app.

### Ganti akun

Data lokal dipisah per `user_id` dan dihapus saat pengguna memilih keluar. Data satu akun tidak boleh terlihat di akun lain.

Jika sesi diakhiri oleh server, data lokal disembunyikan tetapi tidak dihapus, karena mungkin ada catatan yang belum terkirim.

## 6. State

- Data dari Drift: `StreamProvider`.
- Form dan aksi: `Notifier` atau `AsyncNotifier` per layar.
- Ringkasan: provider turunan yang memanggil fungsi domain.
- Waktu sekarang lewat `clockProvider`, supaya durasi tidur dan umur bisa dites dengan jam tetap.

## 7. Navigasi

Lima tab dengan `StatefulShellRoute`: Home, Susu, Popok, Pompa, Tidur. Path sama dengan web. Di Android, tombol Back dari tab lain kembali ke Home dulu, baru keluar dari app. Pertumbuhan, profil, dan pengaturan dibuka dari Home. Pengguna tanpa sesi diarahkan ke `/login`, lalu kembali ke tujuan awal setelah login. Sesi yang tersimpan tetap membuka app saat offline.

## 8. Konfigurasi

- URL dan anon key Supabase masuk lewat `--dart-define-from-file=env/dev.json`.
- `env/*.json` masuk `.gitignore`. Yang di-commit hanya `env/example.json`.
- Service role key tidak pernah dipakai di app.

## 9. Pengujian

| Jenis | Yang dites |
|---|---|
| Unit | Semua aturan domain, terutama tidur, umur, WHO, dan jadwal |
| Kesesuaian dengan web | Output fungsi TypeScript disimpan sebagai JSON lewat `tool/web_fixtures/`, lalu dibandingkan dengan Dart |
| Repository dan sync | Drift di memori dengan Supabase tiruan: offline, kirim ulang, halaman gagal, penghapusan |
| Widget | Validasi form Susu, Popok, Tidur, dan Pertumbuhan |
| Golden | Grafik WHO |
| Integrasi | Login, catat susu, lihat di linimasa |

## 10. CI

GitHub Actions menjalankan cek format, `flutter analyze`, dan `flutter test` di setiap push. Build APK rilis dijalankan saat membuat tag versi.

## 11. Risiko

| Risiko | Penanganan |
|---|---|
| Sinkronisasi menghapus data | Hapus lokal hanya setelah semua halaman berhasil; dites khusus |
| Bug merusak data asli | Backend sama dengan web, jadi app hanya login dengan akun contoh sampai sinkronisasi teruji. RLS memisahkan data antar akun |
| Tarikan penuh makin berat | Cukup untuk satu keluarga; diukur dengan 10.000 baris di database lokal dan server tiruan |
| Hasil hitungan berbeda dari web | Test kesesuaian dengan fixture JSON |
