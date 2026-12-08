USE ecommerce_db;
-- One row per order line, with revenue / cost / profit. Cancelled orders excluded.
-- Power BI connects to this view.
CREATE OR REPLACE VIEW v_sales_fact AS
SELECT
    oi.order_item_id,
    o.order_id,
    o.order_date,
    o.ship_date,
    o.ship_mode,
    o.status,
    c.customer_id,
    c.customer_name,
    c.city,
    c.state,
    c.segment,
    p.product_id,
    p.product_name,
    p.category,
    p.sub_category,
    oi.quantity,
    oi.discount,
    ROUND(oi.quantity * p.unit_price * (1 - oi.discount), 2) AS revenue,
    ROUND(oi.quantity * p.unit_cost, 2)                      AS cost,
    ROUND(oi.quantity * p.unit_price * (1 - oi.discount)
          - oi.quantity * p.unit_cost, 2)                    AS profit
FROM order_items oi
JOIN orders    o ON o.order_id    = oi.order_id
JOIN customers c ON c.customer_id = o.customer_id
JOIN products  p ON p.product_id  = oi.product_id
WHERE o.status <> 'Cancelled';

SELECT COUNT(*) AS rows_in_view FROM v_sales_fact;
