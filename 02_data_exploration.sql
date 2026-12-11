-- 02: Initial data exploration
-- Preview the customer records after importing the dataset.

USE clysis;
GO

SELECT *
FROM dbo.customers;

-- Optional: inspect the number of records.
SELECT COUNT(*) AS total_records
FROM dbo.customers;
