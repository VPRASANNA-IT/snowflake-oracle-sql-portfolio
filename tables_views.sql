CREATE TABLE customers (
  customer_id NUMBER PRIMARY KEY,
  customer_name VARCHAR2(100),
  created_date DATE
);

CREATE VIEW active_customers AS
SELECT customer_id, customer_name
FROM customers
WHERE created_date >= SYSDATE - 30;
