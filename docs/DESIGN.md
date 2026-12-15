# Desain

Status: draft untuk review. Warna dan karakter mengikuti versi web; navigasi dan form disesuaikan untuk HP.

## 1. Arah

Tenang, lembut, dan mudah dibaca saat lelah atau di kamar gelap. Aksi yang paling sering dipakai ada di jangkauan ibu jari.

## 2. Warna

| Token | Nilai | Dipakai untuk |
|---|---|---|
| `background` | `#F7F4FF` | Latar |
| `card` | `#FFFFFF` | Kartu |
| `foreground` | `#443D5C` | Teks utama |
| `mutedForeground` | `#6B6185` | Teks sekunder (lebih gelap dari web) |
| `brand` | `#7C6CE0` | Ungu asli web, untuk ikon dan bidang besar |
| `primary` | `#6656CC` | Tombol, teks, tautan (lebih gelap dari web) |
| `onPrimary` | `#FFFFFF` | Teks di atas primary |
| `lilac` / `onLilac` | `#E4D9FC` / `#4C3D6E` | Chip, sorotan |
| `sky` / `onSky` | `#D4E2F8` / `#3D5270` | Aksen |
| `mint` / `onMint` | `#D8EBE3` / `#3D6B58` | Aksen |
| `muted` | `#F0EBFA` | Latar sekunder |
| `border` | `#E2DAF2` | Garis |
| `outline` | `#847AA3` | Garis isian dan tombol |
| `error` | `#B83A45` | Hapus, error (lebih gelap dari web) |

Warna ditulis langsung di `ColorScheme` dan `ThemeExtension`, tidak dibuat otomatis dari satu warna. Warna teks minimal berkontras 4.5:1 dan garis isian 3:1. Keduanya dijaga oleh test.

Warna per jenis catatan: susu lilac, pompa ungu, popok kuning, tidur indigo. Jenis selalu dibedakan juga dengan ikon dan teks, bukan warna saja.

## 3. Tipografi dan bentuk

- Font Nunito, dibundel di app supaya tersedia offline. Teks biasa memakai bobot 500, karena 400 terlalu tipis di layar HP. Judul memakai 600 dan 700.
- Angka durasi dan jam memakai angka selebar sama (`tabularFigures`).
- Sudut: kartu 24, panel 28. Tombol, isian, dan chip bulat penuh, seperti di web.
- Jarak memakai kelipatan 4. Tepi layar 16.
- Target sentuh minimal 48 dp.

Efek kaca dari versi web hanya dipakai di bar navigasi. Blur di setiap kartu membebani HP kelas bawah.

## 4. Navigasi

```
Login
└── Tab bawah
    ├── Home ── Profil anak
    │        ├─ Pertumbuhan
    │        └─ Pengaturan (bahasa, pengingat, akun)
    ├── Susu
    ├── Popok
    ├── Pompa
    └── Tidur
        (tombol catat cepat tersedia di semua tab)
```

Perbedaan dari web: form catat dibuka sebagai bottom sheet, dan menu "lainnya" pindah ke Home.

Home dibangun bertahap. Kartu "Aktivitas hari ini" hanya berisi jenis catatan yang sudah ada di app (Susu, Pompa, Tidur). Popok, profil, pertumbuhan, dan jadwal ditambahkan setelah fiturnya ada, supaya Home tidak menampilkan angka yang belum bisa dicatat.

## 5. Pola layar

**Layar fitur** (Susu, Popok, Pompa, Tidur), dari atas ke bawah:
1. Catatan terakhir dan jadwal berikutnya
2. Pilihan hari
3. Ringkasan dengan pilihan periode: hari yang dipilih, 7 hari, 30 hari, atau rentang tanggal. Jarak antar catatan muncul kalau ada minimal dua catatan
4. Riwayat hari itu

Pilihan hari ada di atas ringkasan karena mengubah keduanya. Di web letaknya di antara ringkasan dan riwayat. Seperti di web, memilih hari mengembalikan periode ke hari itu, dan label jumlah mengikuti periode ("minum dalam 7 hari terakhir").

Ringkasan tetap tampil di hari kosong, supaya periode lain tetap bisa dipilih. Rentang tanggal memakai pemilih rentang bawaan Flutter, satu layar untuk mulai dan selesai. Di web ada dua kolom tanggal, dan namanya "Kostum tanggal"; di app namanya "Rentang tanggal".

Periode lebih dari satu hari menampilkan grafik "Minum harian", seperti di web: satu titik per hari, garis dengan area di bawahnya, dan angka di atas titik untuk 7 hari atau kurang. Untuk 30 hari hanya lima tanggal yang ditulis, dan angkanya muncul saat titik diketuk. Ketukan memilih titik terdekat, karena di HP 30 titik hanya berjarak sekitar 10 dp. Pembaca layar membacakan setiap hari beserta jumlahnya.

Urutan ini dibangun sekali di `LogDayView` (dan aksinya di `LogScreenState`). Setiap fitur hanya mengisi bagian khasnya: isi kartu ringkasan, teks kartu riwayat, dan teks grafik. Ringkasan Pompa berisi jumlah sesi, total, dan rata-rata dalam tiga kotak sejajar seperti di web; sesi 0 ml ikut dihitung dalam rata-rata. Tidur memakai dua kartu terakhir (terakhir tidur dan terakhir bangun) sebagai pengganti kartu biasa, dan grafiknya berisi menit tidur per hari dengan label durasi. Angka Tidur dihitung dari semua catatan, bukan hanya catatan di periode itu, karena tidur malam yang dimulai kemarin tetap dihitung bagian paginya.

**Form catat**
- Tanggal dan jam sudah terisi waktu sekarang.
- Dibuka lewat tombol +, dalam panel putih dari bawah. Di web form selalu tampil di halaman, sehingga ringkasan dan riwayat terdorong jauh ke bawah.
- Chip preset di bawah isian angka.
- Tombol simpan redup sampai isian lengkap.
- Tombol simpan tetap terlihat di atas keyboard.
- Setelah simpan: sheet tertutup, lalu snackbar dengan aksi WhatsApp.
- Semua form memakai kerangka yang sama (`LogFormFrame`): judul, tanggal dan jam, isian khas fitur, lalu tombol simpan. Fitur baru hanya menulis isiannya sendiri. Bagian yang menentukan isi form, seperti pilihan Tidur atau Bangun, boleh diletakkan di atas tanggal (`leading`), dan label tanggal serta jam boleh diganti.
- Pompa memakai chip ml yang sama dengan botol, seperti di web, dan boleh 0 ml.

**Riwayat**
- Ketuk baris untuk mengubah. Menu ⋮ di ujung baris berisi kirim ke WhatsApp, ubah, dan hapus. Hapus selalu dikonfirmasi.
- Di web ketiga aksi tampil sebagai ikon di setiap baris. Di HP tempatnya terlalu sempit, jadi digabung dalam satu menu.

**Pesan**
- Setiap tab punya pesannya sendiri, sehingga pesan dari tab Susu tidak ikut muncul di tab lain.

## 6. Keadaan layar

| Keadaan | Tampilan |
|---|---|
| Pertama kali memuat | Skeleton |
| Kosong | Ilustrasi kecil, satu kalimat, tombol catat |
| Offline | Bar tipis; layar tetap bisa dipakai |
| Belum terkirim | Ikon kecil di baris |
| Gagal terkirim | Tanda di baris dengan pilihan coba lagi atau hapus |
| Error memuat | Pesan singkat dan tombol coba lagi |

## 7. Aksesibilitas

- Semua ikon tombol punya label.
- Layar tetap terbaca pada ukuran teks 200%.
- Animasi dikurangi jika pengaturan sistem memintanya.
- Grafik punya ringkasan teks untuk pembaca layar.

## 8. Bahasa dan format

- App mengikuti bahasa HP, dan pengguna bisa memilih sendiri. Berbeda dari web yang selalu mulai dengan Indonesia.
- HP dengan bahasa selain Indonesia dan Inggris memakai Indonesia.
- Jam: 24 jam untuk Indonesia, AM/PM untuk Inggris.
- Desimal: koma untuk Indonesia, titik untuk Inggris.
- Teks diambil dari file terjemahan web supaya istilahnya sama.

## 9. Aset

Ikon Lucide, ditambah ikon popok dan pompa buatan sendiri dari versi web. Logo diambil dari `public/logo.png` di repo web.
