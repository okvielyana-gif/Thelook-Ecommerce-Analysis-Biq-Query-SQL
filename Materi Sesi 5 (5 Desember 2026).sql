select
count (distinct order_id) as jumlah_order_unik, count (*) as jumlah_baris
from bigquery-public-data.thelook_ecommerce.orders;

select
count (distinct id) as jumlah_order_item_unik, count (distinct order_id) as jumlah_order_unik, count (*) as jumlah_baris
from bigquery-public-data.thelook_ecommerce.order_items;

select
count (distinct id) as jumlah_produk_unik, count (*) as jumlah_baris
from bigquery-public-data.thelook_ecommerce.products;

select
o.order_id, o.status, u.first_name, u.last_name 
from bigquery-public-data.thelook_ecommerce.orders o
inner join bigquery-public-data.thelook_ecommerce.users u
on o.user_id=u.id
limit 10;

select
oi.order_id, 
oi.product_id, 
p.category, 
p.name
from 'bigquery-public-data.thelook_ecommerce.order_items' oi
inner join 'bigquery-public-data.thelook_ecommerce.products' p
on oi.product_id = p.id
limit 10;

SELECT
o.order_id,  
u.first_name, 
u.last_name,
o.status,
CASE
WHEN status = 'Complete' THEN 'Selesai'
WHEN status = 'Shipped' THEN 'Dalam pengiriman'
WHEN status = 'Processing' THEN 'Diproses'
WHEN status = 'Cancelled' THEN 'Dibatalkan'
ELSE 'Lainnya'
END AS order_category
from bigquery-public-data.thelook_ecommerce.orders o
inner join bigquery-public-data.thelook_ecommerce.users u
on o.user_id=u.id;
