# BASIC FIRST, GAME NEXT

Website belajar teknik dasar bola basket untuk pemula.

- `index.html`: halaman publik.
- `admin.html`: halaman untuk admin mengelola foto dan link YouTube.
- `supabase-setup.sql`: skema dan kebijakan akses Supabase.
- `supabase-feedback-migration.sql`: aktivasi penyimpanan hasil uji coba tanpa mengubah akses admin yang sudah ada.
- `supabase-config.js`: Project URL dan anon/publishable key.
- `SUPABASE_SETUP.md`: panduan konfigurasi editor online.

Editor foto, link YouTube, dan hasil uji coba tersedia di `admin.html`. Supabase Project URL dan publishable key sudah dikonfigurasi; skema Supabase harus diperbarui dari `supabase-setup.sql` setelah perubahan fitur. Jangan pernah memasukkan `service_role` key ke file publik.
