# Katalog Sparepart Kendaraan

Aplikasi mobile katalog sparepart kendaraan berbasis Flutter dengan Supabase sebagai backend (database & storage).

---

## Fitur

- Menampilkan daftar sparepart dengan foto, nama, harga, dan deskripsi
- Upload foto produk via kamera atau galeri
- Tambah dan hapus data sparepart
- Data & foto tersimpan di cloud (Supabase)

---

## Tech Stack

- **Flutter** — framework UI mobile (Android & iOS)
- **Supabase** — backend as a service (PostgreSQL database + file storage)
- **image_picker** — akses kamera dan galeri
- **intl** — format mata uang Rupiah

---

## Struktur Project

```
lib/
├── main.dart               # Entry point + inisialisasi Supabase
├── home_page.dart          # Halaman utama daftar katalog
├── add_product_page.dart   # Halaman tambah produk + upload foto
├── models/
│   └── produk.dart         # Model data produk
└── services/
    └── supabase_service.dart  # Fungsi koneksi ke Supabase
```

---

## Setup & Instalasi

### 1. Clone Repository

```bash
git clone https://github.com/AthaRifyan/Tugas-PBM-Katalog-Sparepart.git
cd Tugas-PBM-Katalog-Sparepart
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Konfigurasi Supabase

Aplikasi ini menggunakan Supabase sebagai backend. Ikuti langkah berikut:

#### 3a. Buat Project Supabase
1. Buka [https://supabase.com](https://supabase.com) dan login
2. Klik **"New project"**, isi nama project dan pilih region **Southeast Asia (Singapore)**
3. Tunggu project selesai dibuat

#### 3b. Buat Tabel Database
Buka **SQL Editor** di dashboard Supabase, jalankan query berikut:

```sql
create table produk (
  id uuid default gen_random_uuid() primary key,
  nama text not null,
  harga bigint not null,
  deskripsi text,
  foto_url text,
  created_at timestamp with time zone default now()
);

alter table produk enable row level security;

create policy "Allow all access"
on produk for all
using (true)
with check (true);
```

#### 3c. Buat Storage Bucket
1. Di sidebar Supabase, klik **Storage** → **New bucket**
2. Nama bucket: `sparepart-images`
3. Aktifkan **Public bucket**
4. Klik **Create bucket**

Lalu buat policy storage via **SQL Editor**:

```sql
create policy "Allow upload and read"
on storage.objects for all
using (bucket_id = 'sparepart-images')
with check (bucket_id = 'sparepart-images');
```

#### 3d. Ambil URL & API Key
1. Di sidebar Supabase, klik **Settings** → **API**
2. Salin **Project URL** dan **anon public key**

#### 3e. Isi Konfigurasi di Kode

Buka file `lib/main.dart`, cari bagian ini dan **ganti dengan URL dan key milikmu**:

```dart
await Supabase.initialize(
  url: 'https://XXXXXXXXXXXX.supabase.co', // ← ganti dengan Project URL kamu
  anonKey: 'YOUR_ANON_KEY',               // ← ganti dengan anon public key kamu
);
```

Contoh setelah diisi:

```dart
await Supabase.initialize(
  url: 'https://abcdefghijklmn.supabase.co',
  anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...',
);
```

> ⚠️ **Jangan pernah commit API key ke repository publik.** Untuk production, gunakan file `.env` dan tambahkan ke `.gitignore`.

### 4. Jalankan Aplikasi

```bash
flutter run
```

---

## Cara Penggunaan

1. **Lihat katalog** — buka app, semua sparepart ditampilkan di halaman utama
2. **Tambah sparepart** — klik tombol **+** di pojok kanan bawah
3. **Upload foto** — tap area foto, pilih antara **Kamera** atau **Galeri**
4. **Isi data** — masukkan nama, harga, dan deskripsi sparepart
5. **Simpan** — klik **"Simpan Produk"**, data langsung tersimpan ke Supabase
6. **Hapus sparepart** — tap ikon 🗑️ di kartu produk, konfirmasi hapus

---

## Dependensi

| Package | Versi | Kegunaan |
|---|---|---|
| `supabase_flutter` | ^2.14.4 | Koneksi database & storage |
| `image_picker` | ^1.2.2 | Akses kamera & galeri |
| `intl` | ^0.20.2 | Format harga Rupiah |