-- 01: Database setup
-- Run this script first in Microsoft SQL Server.
-- Change the database name if you prefer a different name.

CREATE DATABASE clysis;
GO

USE clysis;
GO

-- Import your customer dataset into a table named dbo.customers
-- before running the analysis scripts.

-- Check that the table is available:
SELECT TOP 10 *
FROM dbo.customers;
