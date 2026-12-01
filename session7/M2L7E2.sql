USE students;

CREATE VIEW v_order_info AS
SELECT
    orders.order_id,
    orders.order_date,
    customers.customer_name
FROM orders
INNER JOIN customers
ON orders.customer_id = customers.customer_id;
