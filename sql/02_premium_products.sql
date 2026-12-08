-- Q2. Identifikasi Produk Premium
-- Tim    : Marketing
-- Tujuan : Menyiapkan daftar produk premium (retail_price > 100) untuk kampanye.
-- Teknik : WHERE, ORDER BY, DESC

SELECT
  name,
  category,
  brand,
  retail_price
FROM `bigquery-public-data.thelook_ecommerce.products`
-- WHERE menyaring baris SEBELUM diurutkan: hanya produk dengan harga di atas 100.
WHERE retail_price > 100
-- DESC mengurutkan dari harga tertinggi ke terendah agar produk
-- paling premium muncul paling atas.
ORDER BY retail_price DESC;
