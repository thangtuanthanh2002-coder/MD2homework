USE students;

CREATE INDEX idx_category_price
ON products(category, price);
