USE RetailSalesForecasting;

-- 1. Historical weekly sales
CREATE TABLE dbo.stg_Train(
	Store        NVARCHAR(100),
    Dept         NVARCHAR(100),
    Date         NVARCHAR(100),
    Weekly_Sales NVARCHAR(100),
    IsHoliday    NVARCHAR(100));

--2. Weekly economic and weather features
CREATE TABLE dbo.stg_Features(
    Store         NVARCHAR(100),
    Date          NVARCHAR(100),
    Temperature   NVARCHAR(100),
    Fuel_Price    NVARCHAR(100),
    MarkDown1     NVARCHAR(100),
    MarkDown2     NVARCHAR(100),
    MarkDown3     NVARCHAR(100),
    MarkDown4     NVARCHAR(100),
    MarkDown5     NVARCHAR(100),
    CPI           NVARCHAR(100),
    Unemployment  NVARCHAR(100),
    IsHoliday     NVARCHAR(100));

--3. Store information
CREATE TABLE dbo.stg_Stores(
    Store NVARCHAR(100),
    Type  NVARCHAR(100),
    Size  NVARCHAR(100));

SELECT TABLE_NAME, COLUMN_NAME,DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN(
    'stg_train',
    'stg_Features',
    'stg_stores'
)
ORDER BY Table_Name, ORDINAL_POSITION;
 
-- Verify Table 
SELECT 'stg_Train' AS TableName, COUNT(*) AS TotalRows
FROM dbo.stg_Train

UNION ALL

SELECT 'stg_Features', COUNT(*)
FROM dbo.stg_Features

UNION ALL

SELECT 'stg_Stores', COUNT(*)
FROM dbo.stg_Stores;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN (
    'stg_Train',
    'stg_Features',
    'stg_Stores'
)
ORDER BY TABLE_NAME, ORDINAL_POSITION;

-- Sample Records
SELECT TOP 10 * FROM dbo.stg_Train;

SELECT TOP 10 * FROM dbo.stg_Features;

SELECT TOP 10 * FROM dbo.stg_Stores;