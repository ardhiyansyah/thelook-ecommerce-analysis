-- Q1. Analisis Produk
-- Tim    : Product
-- Tujuan : Melihat karakteristik produk yang dijual.
-- Teknik : SELECT, FROM, LIMIT

SELECT
  name,          -- Nama produk
  category,      -- Kategori produk
  department,    -- Department (segmen target produk)
  brand,         -- Merek produk
  retail_price   -- Harga retail produk
FROM `bigquery-public-data.thelook_ecommerce.products`
-- LIMIT membatasi output ke 20 baris agar hasil ringkas dan hemat biaya scan.
-- Catatan: tanpa ORDER BY, urutan 20 baris ini tidak dijamin konsisten.
LIMIT 20;
