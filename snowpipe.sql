CREATE OR REPLACE PIPE sales_pipe
AUTO_INGEST = TRUE
AS
COPY INTO sales_data
FROM @sales_stage
FILE_FORMAT = (TYPE = 'CSV');
