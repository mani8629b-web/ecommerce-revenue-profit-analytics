USE ecommerce_db;
-- Q: Duplicate order IDs (expect 0 rows)
SELECT order_id, COUNT(*) AS n FROM orders GROUP BY order_id HAVING COUNT(*) > 1;
-- Q: Orders with no customer (expect 0 rows)
SELECT o.order_id FROM orders o LEFT JOIN customers c ON c.customer_id = o.customer_id WHERE c.customer_id IS NULL;
-- Q: Order items with no product (expect 0 rows)
SELECT oi.order_item_id FROM order_items oi LEFT JOIN products p ON p.product_id = oi.product_id WHERE p.product_id IS NULL;
-- Q: NULL or invalid quantity/discount (expect 0)
SELECT COUNT(*) AS bad_rows FROM order_items WHERE quantity IS NULL OR quantity <= 0 OR discount < 0 OR discount > 1;
-- Q: Ship date before order date (expect 0)
SELECT COUNT(*) AS bad_dates FROM orders WHERE ship_date < order_date;
-- Q: Products priced below cost (expect 0 rows)
SELECT product_id, product_name FROM products WHERE unit_price < unit_cost;
