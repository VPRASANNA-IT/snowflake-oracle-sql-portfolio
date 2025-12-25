CREATE OR REPLACE PROCEDURE load_customers IS
BEGIN
  INSERT INTO customers VALUES (1, 'John Doe', SYSDATE);
  COMMIT;
END;
/

CREATE OR REPLACE FUNCTION get_customer_count
RETURN NUMBER IS
  cnt NUMBER;
BEGIN
  SELECT COUNT(*) INTO cnt FROM customers;
  RETURN cnt;
END;
/
