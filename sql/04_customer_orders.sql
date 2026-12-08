-- Q4. Mengenal Pelanggan dan Pesanan
-- Tim    : CRM
-- Tujuan : Melihat pelanggan yang melakukan pemesanan.
-- Teknik : INNER JOIN, ON, alias tabel

SELECT
  o.order_id,      -- ID pesanan
  o.status,        -- Status pesanan (mis. Shipped, Complete, dst.)
  o.created_at,    -- Waktu pesanan dibuat
  u.first_name,    -- Nama depan pelanggan
  u.last_name      -- Nama belakang pelanggan
FROM `bigquery-public-data.thelook_ecommerce.orders` AS o   -- alias "o" = orders
-- INNER JOIN hanya mempertahankan pesanan yang punya pelanggan yang cocok,
-- sehingga hasilnya persis "pelanggan yang melakukan pemesanan".
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` AS u  -- alias "u" = users
  ON o.user_id = u.id   -- kunci relasi: orders.user_id -> users.id
ORDER BY u.id DESC;
