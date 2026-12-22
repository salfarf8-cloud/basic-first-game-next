# Setup editor foto dan YouTube

Editor memakai Supabase untuk menyimpan perubahan agar terlihat oleh semua pengunjung. Jangan pernah masukkan password database atau `service_role` key ke website.

## Mengaktifkan edit hasil uji coba (pembaruan)

Setelah perubahan fitur diterbitkan, buka **Supabase → SQL Editor → New query**, salin seluruh isi [`supabase-feedback-migration.sql`](https://raw.githubusercontent.com/salfarf8-cloud/basic-first-game-next/main/supabase-feedback-migration.sql), lalu tekan **Run**. Skrip ini hanya menambah tabel hasil uji coba dan memakai aturan admin yang sudah ada; tidak perlu mengganti email admin atau menjalankan ulang setup penuh. Setelah sukses, admin dapat mengisi hasil nyata melalui `admin.html`.

1. Di halaman **New project**, beri nama `basic-first-game-next`, buat password database dan simpan sendiri, pilih region **Singapore** jika tersedia (kalau tidak, biarkan **Auto**). Biarkan **Enable Data API** aktif, opsi lain tetap default, lalu buat project.
2. Setelah project siap, buka **Authentication → Users → Add user/Create new user**. Buat akun admin dengan email dan password yang kamu simpan sendiri.
3. Buka **SQL Editor → New query**. Salin isi file [`supabase-setup.sql`](https://raw.githubusercontent.com/salfarf8-cloud/basic-first-game-next/main/supabase-setup.sql), ganti `YOUR_ADMIN_EMAIL` dengan email akun admin, lalu tekan **Run**. Aman dijalankan ulang saat fitur tabel berubah.
4. Buka **Project Settings → API** (atau **API Keys**). Ambil **Project URL** dan **anon/publishable key**—jangan ambil `service_role`/secret key.
5. Isi `supabase-config.js`: `url` dengan Project URL dan `anonKey` dengan anon/publishable key. Commit perubahan ke branch `main`.
6. Buka `/admin.html`, masuk dengan akun admin, lalu unggah foto, simpan link YouTube, atau isi hasil uji coba yang benar-benar didapat. Foto JPG, PNG, atau WebP maksimal 5 MB.

Tabel mengizinkan pengunjung membaca konten; RLS membatasi perubahan ke email admin. `basic-first-game-next-v5.html` tetap tersedia sebagai salinan versi awal.
