-- 1. Products with category names
SELECT p.product_id,p.product_name,c.category_name,p.price,p.stock_quantity
FROM product p JOIN category c ON c.category_id=p.category_id ORDER BY p.product_name;
-- 2. Customer order history (newest first)
SELECT o.order_id,o.order_date,o.order_status FROM orders o JOIN customer c ON c.customer_id=o.customer_id
WHERE c.email='arun@example.com' ORDER BY o.order_date DESC;
-- 3. Order line details
SELECT oi.order_id,p.product_name,oi.quantity,oi.unit_price,(oi.quantity*oi.unit_price) line_total
FROM order_item oi JOIN product p ON p.product_id=oi.product_id WHERE oi.order_id=1;
-- 4. Low-stock products
SELECT product_id,product_name,stock_quantity FROM product WHERE stock_quantity<10 ORDER BY stock_quantity;
-- 5. Total amount per order
SELECT order_id,SUM(quantity*unit_price) order_total FROM order_item GROUP BY order_id ORDER BY order_id;
-- 6. Payments summarized by status
SELECT payment_status,COUNT(*) payment_count,SUM(amount) total_amount FROM payment GROUP BY payment_status;
-- 7. Orders with customer and delivery city
SELECT o.order_id,c.full_name,a.city,o.order_status,o.order_date FROM orders o
JOIN customer c ON c.customer_id=o.customer_id JOIN address a ON a.address_id=o.address_id ORDER BY o.order_date DESC;
