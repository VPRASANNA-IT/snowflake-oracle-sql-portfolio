CREATE OR REPLACE STREAM sales_stream
ON TABLE sales_data;

CREATE OR REPLACE TASK sales_task
WAREHOUSE = compute_wh
SCHEDULE = '5 MINUTE'
AS
INSERT INTO sales_history
SELECT * FROM sales_stream;
