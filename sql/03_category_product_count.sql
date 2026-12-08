-- Q3. Evaluasi Kategori Produk
-- Tim    : Product
-- Tujuan : Mengetahui kategori dengan jumlah produk terbanyak.
-- Teknik : COUNT, GROUP BY, ORDER BY

SELECT
  category AS kategori_produk,
  -- COUNT(*) menghitung jumlah baris (= jumlah produk) di setiap kategori.
  -- Versi awal memakai COUNT(distribution_center_id), yang hanya menghitung
  -- baris dengan nilai kolom tersebut tidak NULL.
  COUNT(*) AS jumlah_produk
FROM `bigquery-public-data.thelook_ecommerce.products`
-- GROUP BY membentuk satu baris per kategori. BigQuery mengizinkan
-- pemakaian alias SELECT (kategori_produk) di GROUP BY.
GROUP BY kategori_produk
-- Urut dari jumlah produk terbesar.
ORDER BY jumlah_produk DESC;
