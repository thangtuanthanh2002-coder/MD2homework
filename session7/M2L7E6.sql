USE students;

CREATE INDEX idx_search_status_order_date
ON orders(status, order_date);