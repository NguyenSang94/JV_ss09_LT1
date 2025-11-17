CREATE TABLE Orders(
                       order_id SERIAL PRIMARY KEY,
                       customer_id INT,
                       order_date DATE,
                       total_amount NUMERIC(10,2)
);
--1
CREATE INDEX idx_orders_customer
    ON Orders(customer_id);
--2.
EXPLAIN ANALYZE
SELECT * FROM Orders WHERE customer_id = 5;
