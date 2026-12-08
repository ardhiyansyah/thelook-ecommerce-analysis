-- Q5. Analisis Penjualan per Kategori
-- Tim    : Manajer Bisnis
-- Tujuan : Mengetahui kategori dengan nilai penjualan terbesar.
-- Teknik : INNER JOIN, SUM, GROUP BY, ORDER BY

SELECT
  p.category,
  -- SUM menjumlahkan sale_price per item untuk mendapatkan TOTAL NILAI penjualan.
  -- Versi awal memakai COUNT(), yang hanya menghasilkan jumlah item terjual.
  SUM(oi.sale_price) AS total_penjualan
FROM `bigquery-public-data.thelook_ecommerce.products` AS p
-- JOIN menghubungkan setiap item pesanan dengan produknya,
-- karena kategori hanya ada di tabel products.
INNER JOIN `bigquery-public-data.thelook_ecommerce.order_items` AS oi
  ON p.id = oi.product_id   -- kunci relasi: products.id -> order_items.product_id
GROUP BY p.category          -- satu baris hasil per kategori
ORDER BY total_penjualan DESC;  -- kategori dengan penjualan terbesar di atas
