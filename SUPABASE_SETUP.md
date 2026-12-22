# Setup editor foto dan YouTube

Halaman admin memakai Supabase untuk menyimpan perubahan online. Jangan masukkan `service_role` key ke file website; gunakan hanya Project URL dan `anon`/publishable key.

1. Buat project Supabase, lalu buat satu pengguna admin di **Authentication → Users** menggunakan email admin.
2. Buka **SQL Editor**, salin isi `supabase-setup.sql`, ganti `YOUR_ADMIN_EMAIL` dengan email admin, lalu jalankan seluruh SQL.
3. Di **Project Settings → API**, salin Project URL dan anon/publishable key ke `supabase-config.js`. Isi `adminEmail` dengan email yang sama.
4. Unggah `index.html`, `admin.html`, `supabase-config.js`, dan file panduan ini ke root repo GitHub Pages. Jalankan SQL di Supabase, jangan tempel SQL sebagai halaman website.
5. Buka `admin.html`, masuk dengan email dan kata sandi pengguna Supabase, lalu unggah foto atau isi link YouTube. Foto JPG, PNG, dan WebP maksimal 5 MB.

Tabel mengizinkan semua orang membaca konten; kebijakan RLS hanya mengizinkan email admin yang ditentukan untuk menambah, mengganti, atau menghapus konten. `basic-first-game-next-v5.html` adalah salinan awal yang tidak berubah.
