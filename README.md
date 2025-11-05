# RUANGKELAS

Website sekolah sederhana (PHP + MySQL)

## Cara Setup
1. Import `database.sql` ke MySQL (buat database `ruangkelas` dulu).
2. Edit `config/config.php` jika perlu (user/password db).
3. Jalankan di XAMPP/Laragon/localhost, buka `/public/index.php`.

## Akun Default
- Guru: `guru1` / `password`
- Siswa: `murid1` s/d `murid40` / `password`

## Struktur Folder
- `/config` : Koneksi DB
- `/public` : File utama (index, dashboard, dsb)
- `/actions` : Proses aksi (login, upload, dsb)
- `/views` : (opsional, untuk template)
- `/uploads` : File PR siswa
- `/assets` : CSS & JS

## Fitur
- Login guru/siswa
- Dashboard sesuai role
- Upload PR (pdf/docx/jpg/png, max 10MB)
- Absen harian
- CRUD user, mapel, tugas (guru)
- Rekap absensi
- Validasi upload & konfirmasi hapus (JS)

---

**Password default sudah di-hash. Untuk login gunakan password:**

`password`
