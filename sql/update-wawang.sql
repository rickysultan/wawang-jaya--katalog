-- ★ Jalankan SEKALI di Supabase SQL Editor bila database SUDAH berisi data lama.
-- (schema.sql hanya mengisi data awal untuk database baru; data yang sudah ada tidak ditimpa.)
-- Alternatif tanpa SQL: ubah semuanya lewat admin (#admin).

UPDATE public.profile SET
    name = 'Wawang Jaya Katalog',
    bio  = 'Menjual Berbagai Macam Kerupuk matang maupun mentah, Keripik, Abon, dan Aneka Sambal yang cocok untuk teman makan. Cuss langsung order sekarang'
WHERE id = 1;

UPDATE public.links SET
    title    = 'Temui toko kami di Google Maps',
    subtitle = 'Jl. Garuda No.40, Kepuh, Betro, Kec. Sedati, Kabupaten Sidoarjo, Jawa Timur 61253',
    url      = 'https://maps.app.goo.gl/BKqHQPAA4cpk8w5M9'
WHERE title ILIKE '%Google Maps%';

-- Nama koleksi lama -> baru (urutan sort 1, 2, 3). Produk di dalamnya tetap ikut.
UPDATE public.collections SET title = 'Kaos'         WHERE sort = 1;
UPDATE public.collections SET title = 'Jacket'       WHERE sort = 2;
UPDATE public.collections SET title = 'Celana Levis' WHERE sort = 3;
