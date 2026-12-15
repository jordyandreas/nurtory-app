# Model Data

Ringkasan skema Supabase yang dipakai app. Sumber aslinya adalah `supabase/migrations/` di repo web, per 14 Desember 2026. **Jangan ubah skema dari project ini.**

## Aturan umum

- Setiap tabel dilindungi RLS: pengguna hanya bisa mengakses baris miliknya (`auth.uid() = user_id`).
- Tanggal dan jam adalah waktu lokal perangkat, tanpa zona waktu. Jangan diubah ke UTC.
  - Tanggal: `yyyy-MM-dd`
  - Jam: kirim `HH:mm:00`. Server mengembalikan `HH:mm:ss`, lalu app memakai `HH:mm`.
- `id` catatan adalah UUID yang dibuat di klien.
- `created_at` diisi server. Jangan dikirim.
- Nilai pilihan yang tidak dikenal tidak boleh membuat app crash. Pakai nilai cadangan seperti di web.

## Tabel v1.0

### `child_profiles` (satu baris per akun)

| Kolom | Tipe | Catatan |
|---|---|---|
| `user_id` | uuid, PK | |
| `name` | text | Profil dengan nama kosong dianggap belum ada |
| `gender` | text | `boy`, `girl`, `not-yet` |
| `birth_date` | date | Bisa null; profil dianggap belum ada |
| `food_tracking` | text | `auto`, `on`, `off` |
| `elimination_tracking` | text | `auto`, `diaper`, `potty` |

### `feed_logs`

| Kolom | Tipe | Catatan |
|---|---|---|
| `id`, `user_id` | uuid | |
| `logged_date`, `logged_time` | date, time | |
| `kind` | text | `breast`, `bottle-breast`, `formula` |
| `side` | text, null | `left`, `right`, `both`; hanya untuk `breast` |
| `duration_min` | int, null | Minimal 0; hanya untuk `breast` |
| `amount_ml` | int, null | 1 sampai 2000; hanya untuk botol |

### `pump_logs`

`id`, `user_id`, `logged_date`, `logged_time`, `amount_ml` (int, 0 sampai 2000).

### `diaper_logs`

| Kolom | Tipe | Catatan |
|---|---|---|
| `id`, `user_id`, `logged_date`, `logged_time` | | |
| `kind` | text | `pee`, `poop`, `both` |
| `poop_color` | text, null | `yellow`, `green`, `black`, `brown`, `other` |
| `poop_texture` | text, null | `liquid`, `soft`, `solid` |
| `poop_amount` | text, null | `little`, `medium`, `much`; data lama bisa null |

### `sleep_logs`

`id`, `user_id`, `logged_date`, `logged_time`, `kind` (`sleep` atau `wake`). Satu baris adalah satu kejadian, bukan satu sesi.

### `growth_logs`

| Kolom | Tipe | Catatan |
|---|---|---|
| `id`, `user_id` | uuid | |
| `measured_on` | date | Bukan `logged_date`, dan tidak ada jam |
| `weight_kg` | numeric(6,3), null | Layar memakai gram: 3975 g disimpan 3.975 |
| `length_cm`, `head_cm` | numeric(5,1), null | |

Minimal satu ukuran harus terisi. Data lama bisa punya beberapa baris di tanggal yang sama, jadi app harus menggabungkannya saat membaca.

### `user_settings` (satu baris per akun)

`bottle_ml_presets` (int[], 1 sampai 20 isi, null berarti bawaan) dan `glass_size_ml` (100 sampai 1000). Saat menyimpan, kirim hanya kolom yang diubah.

### `schedule_reminders`

PK `user_id` + `kind`. Kolom `kind` (`feed`, `pump`), `enabled`, `interval_minutes` (1 sampai 1440).

## Tabel v1.1

| Tabel | Kolom utama |
|---|---|
| `food_logs` | `name`, `slot` (`breakfast`, `lunch`, `snack`, `dinner`, atau null), `allergy_note` |
| `health_logs` | `kind` (`temperature` atau `medicine`), `name`, `dose`, `temperature_c` |
| `potty_logs` | `kind` (`pee`, `poop`, `accident`, `diaper`) |
| `milestone_logs` | PK `user_id` + `milestone_key`; `achieved_on` |
| `vaccine_logs` | PK `user_id` + `vaccine_key`; `given_on` |

`health_logs` punya aturan: suhu wajib punya `temperature_c`; obat wajib punya `name` dan `temperature_c` harus null.

## Tabel v1.2

`baby_profiles`, `baby_plus_programs`, `vitamin_items`, `vitamin_day_logs`, `kick_logs`, `water_logs`.

Catatan untuk vitamin: web menyimpan dengan menghapus semua baris lalu menulis ulang, dan hanya menyisakan log hari ini dan kemarin. App tidak perlu meniru cara menyimpannya, tetapi tidak boleh mengandalkan riwayat yang lebih lama.

## Tidak dipakai app

`solid_logs` dan `meal_logs` (digantikan `food_logs`), `push_reminder_preferences`, `push_subscriptions`, `scheduled_notifications`, `sync_metadata`, `feedback`.

Baris `profiles` dan `user_settings` dibuat otomatis oleh trigger server saat pengguna mendaftar.

## Tabel khusus lokal (Drift)

Setiap tabel lokal wajib punya `user_id`, termasuk yang baru, supaya datanya ikut terhapus saat keluar.

Selain salinan tabel di atas:

| Tabel | Isi |
|---|---|
| `outbox` | Urutan, akun, tabel, id baris, aksi. Satu catatan paling banyak punya satu antrean. Jumlah percobaan dan error terakhir ditambahkan bersama sinkronisasi |
| `sync_state` | Akun, tabel, waktu sinkronisasi terakhir yang lengkap |

## Project Supabase

App memakai project Supabase yang sama dengan web. Tidak ada project development terpisah.

- Sampai sinkronisasi selesai dan teruji, login di app hanya dengan akun contoh: email berbeda dari akun asli, dengan profil bayi fiktif.
- RLS membatasi setiap akun ke barisnya sendiri, jadi bug di app saat memakai akun contoh tidak menyentuh data akun lain.
- `env/dev.json` berisi URL dan anon key yang sama dengan web, dan tidak di-commit.
- Jangan pernah menjalankan migrasi atau `supabase db push` dari project ini.
- Uji beban memakai database lokal dan server tiruan, bukan backend ini.
