USE RetailSalesForecasting;

-- Check NULL and Blank values in table stg_Train

SELECT
    COUNT(*) AS TotalRows,

    SUM(CASE WHEN Store IS NULL OR TRIM(Store) = '' THEN 1 ELSE 0 END) AS MissingStore,

    SUM(CASE WHEN Dept IS NULL OR TRIM(Dept) = '' THEN 1 ELSE 0 END) AS MissingDept,

    SUM(CASE WHEN Date IS NULL OR TRIM(Date) = '' THEN 1 ELSE 0 END) AS MissingDate,

    SUM(CASE WHEN Weekly_Sales IS NULL OR TRIM(Weekly_Sales) = '' THEN 1 ELSE 0 END) AS MissingSales,

    SUM(CASE WHEN IsHoliday IS NULL OR TRIM(IsHoliday) = '' THEN 1 ELSE 0 END) AS MissingHoliday

FROM dbo.stg_Train;

-- Check NULL and Blank values in table stg_Features

USE RetailSalesForecasting;

SELECT
    COUNT(*) AS TotalRows,

    SUM(CASE WHEN UPPER(TRIM(MarkDown1)) = 'NA' THEN 1 ELSE 0 END) AS Missing_MarkDown1,
    SUM(CASE WHEN UPPER(TRIM(MarkDown2)) = 'NA' THEN 1 ELSE 0 END) AS Missing_MarkDown2,
    SUM(CASE WHEN UPPER(TRIM(MarkDown3)) = 'NA' THEN 1 ELSE 0 END) AS Missing_MarkDown3,
    SUM(CASE WHEN UPPER(TRIM(MarkDown4)) = 'NA' THEN 1 ELSE 0 END) AS Missing_MarkDown4,
    SUM(CASE WHEN UPPER(TRIM(MarkDown5)) = 'NA' THEN 1 ELSE 0 END) AS Missing_MarkDown5,

    SUM(CASE WHEN UPPER(TRIM(CPI)) = 'NA' THEN 1 ELSE 0 END) AS Missing_CPI,
    SUM(CASE WHEN UPPER(TRIM(Unemployment)) = 'NA' THEN 1 ELSE 0 END) AS Missing_Unemployment

FROM dbo.stg_Features;
 
-- Simultaneous missing values "Markdown"
SELECT COUNT(*) As TotalRows, 
    SUM(
        CASE
            WHEN UPPER(TRIM(MarkDown1)) = 'NA'
             AND UPPER(TRIM(MarkDown2)) = 'NA'
             AND UPPER(TRIM(MarkDown3)) = 'NA'
             AND UPPER(TRIM(MarkDown4)) = 'NA'
             AND UPPER(TRIM(MarkDown5)) = 'NA'
            THEN 1 ELSE 0
        END) AS AllMarkdownMissing
FROM dbo.stg_Features;

-- Date Range of Available Markdown data

SELECT
    MIN(TRY_CONVERT(DATE, Date)) AS FirstDate,
    MAX(TRY_CONVERT(DATE, Date)) AS LastDate,
    MIN(
        CASE WHEN UPPER(TRIM(MarkDown1)) <> 'NA'
             THEN TRY_CONVERT(DATE, Date) END
    ) AS FirstMarkdownDate,
    MAX(
        CASE WHEN UPPER(TRIM(MarkDown1)) <> 'NA'
             THEN TRY_CONVERT(DATE, Date) END
    ) AS LastMarkdownDate
FROM dbo.stg_Features;

-- Markdown missing values by year

SELECT
    YEAR(TRY_CONVERT(DATE, Date)) AS SalesYear,
    COUNT(*) AS TotalRows,
    SUM(
        CASE
            WHEN UPPER(TRIM(MarkDown1)) = 'NA'
             AND UPPER(TRIM(MarkDown2)) = 'NA'
             AND UPPER(TRIM(MarkDown3)) = 'NA'
             AND UPPER(TRIM(MarkDown4)) = 'NA'
             AND UPPER(TRIM(MarkDown5)) = 'NA'
            THEN 1 ELSE 0
        END
    ) AS AllMarkdownMissing
FROM dbo.stg_Features
GROUP BY YEAR(TRY_CONVERT(DATE, Date))
ORDER BY SalesYear;

-- Check missing values by year and column

SELECT
    YEAR(TRY_CONVERT(DATE, Date)) AS SalesYear,
    COUNT(*) AS TotalRows,

    SUM(CASE WHEN UPPER(TRIM(MarkDown1)) = 'NA' THEN 1 ELSE 0 END) AS MD1_Missing,
    SUM(CASE WHEN UPPER(TRIM(MarkDown2)) = 'NA' THEN 1 ELSE 0 END) AS MD2_Missing,
    SUM(CASE WHEN UPPER(TRIM(MarkDown3)) = 'NA' THEN 1 ELSE 0 END) AS MD3_Missing,
    SUM(CASE WHEN UPPER(TRIM(MarkDown4)) = 'NA' THEN 1 ELSE 0 END) AS MD4_Missing,
    SUM(CASE WHEN UPPER(TRIM(MarkDown5)) = 'NA' THEN 1 ELSE 0 END) AS MD5_Missing

FROM dbo.stg_Features
GROUP BY YEAR(TRY_CONVERT(DATE, Date))
ORDER BY SalesYear;

-- Available Markdown values and their distributions

SELECT
    MIN(TRY_CONVERT(FLOAT, NULLIF(MarkDown1, 'NA'))) AS MD1_Min,
    MAX(TRY_CONVERT(FLOAT, NULLIF(MarkDown1, 'NA'))) AS MD1_Max,

    MIN(TRY_CONVERT(FLOAT, NULLIF(MarkDown2, 'NA'))) AS MD2_Min,
    MAX(TRY_CONVERT(FLOAT, NULLIF(MarkDown2, 'NA'))) AS MD2_Max,

    MIN(TRY_CONVERT(FLOAT, NULLIF(MarkDown3, 'NA'))) AS MD3_Min,
    MAX(TRY_CONVERT(FLOAT, NULLIF(MarkDown3, 'NA'))) AS MD3_Max,

    MIN(TRY_CONVERT(FLOAT, NULLIF(MarkDown4, 'NA'))) AS MD4_Min,
    MAX(TRY_CONVERT(FLOAT, NULLIF(MarkDown4, 'NA'))) AS MD4_Max,

    MIN(TRY_CONVERT(FLOAT, NULLIF(MarkDown5, 'NA'))) AS MD5_Min,
    MAX(TRY_CONVERT(FLOAT, NULLIF(MarkDown5, 'NA'))) AS MD5_Max
FROM dbo.stg_Features;

--Count negative values

SELECT
    SUM(CASE WHEN TRY_CONVERT(FLOAT, MarkDown1) < 0 THEN 1 ELSE 0 END) AS MD1_Negative,
    SUM(CASE WHEN TRY_CONVERT(FLOAT, MarkDown2) < 0 THEN 1 ELSE 0 END) AS MD2_Negative,
    SUM(CASE WHEN TRY_CONVERT(FLOAT, MarkDown3) < 0 THEN 1 ELSE 0 END) AS MD3_Negative,
    SUM(CASE WHEN TRY_CONVERT(FLOAT, MarkDown4) < 0 THEN 1 ELSE 0 END) AS MD4_Negative,
    SUM(CASE WHEN TRY_CONVERT(FLOAT, MarkDown5) < 0 THEN 1 ELSE 0 END) AS MD5_Negative
FROM dbo.stg_Features;

-- Inspect the negative records
SELECT
    Store,
    Date,
    MarkDown1,
    MarkDown2,
    MarkDown3,
    MarkDown4,
    MarkDown5
FROM dbo.stg_Features
WHERE
    TRY_CONVERT(FLOAT, MarkDown1) < 0
    OR TRY_CONVERT(FLOAT, MarkDown2) < 0
    OR TRY_CONVERT(FLOAT, MarkDown3) < 0
    OR TRY_CONVERT(FLOAT, MarkDown4) < 0
    OR TRY_CONVERT(FLOAT, MarkDown5) < 0
ORDER BY Date, Store;

-- Unusually large Markdown values:

SELECT
    Store,
    Date,
    MarkDown1,
    MarkDown2,
    MarkDown3,
    MarkDown4,
    MarkDown5
FROM dbo.stg_Features
WHERE
    TRY_CONVERT(FLOAT, MarkDown1) > 100000
    OR TRY_CONVERT(FLOAT, MarkDown2) > 100000
    OR TRY_CONVERT(FLOAT, MarkDown3) > 100000
    OR TRY_CONVERT(FLOAT, MarkDown4) > 100000
    OR TRY_CONVERT(FLOAT, MarkDown5) > 100000
ORDER BY Date, Store;

---Duplicate Analysis (stg_train)

SELECT Store, Dept, Date, Count(*) AS DuplicateCount
FROM dbo.stg_train
GROUP BY Store, Dept, Date
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;

--Duplicate Analysis (stg_Features)

SELECT Store, Date, COUNT(*) AS DuplicateCount
FROM dbo.stg_Features
GROUP BY Store, Date
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;

--Duplicate Analysis (stg_Stores)

SELECT Store, COUNT(*) AS DuplicateCount
FROM dbo.stg_Stores
GROUP BY Store
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;

--Relationship between stg_Train and stg_Stores (Store)

SELECT COUNT(DISTINCT t.Store) AS UnmatchedStores
From dbo.stg_Train t
LEFT JOIN dbo.stg_Stores s
ON t.Store = s.Store
WHERE s.Store IS NULL;

--Validate Train-Feature relationship

SELECT COUNT(*) AS UnmatchesSalesRecords
FROM dbo.stg_Train t
LEFT JOIN dbo.stg_Features f
ON t.Store = f.Store 
AND t.Date = f.Date
WHERE f.Store IS NULL;

--Categorical Analysis

SELECT Type, COUNT(*) AS StoreCount
FROM dbo.stg_Stores
GROUP BY TYPE
ORDER BY TYPE;

--Department distribution

SELECT COUNT(DISTINCT Dept) AS TotalDepartments,
COUNT(DISTINCT Store) AS TotalStores
FROM dbo.stg_Train;

--Department Record distribution

SELECT Dept, COUNT(*) AS TotalRecords,
COUNT(DISTINCT Store) AS StoresPresent
FROM dbo.stg_Train
GROUP BY Dept
ORDER BY TotalRecords DESC;

--ANALYZE Store size

SELECT MIN(TRY_CONVERT(INT, Size)) AS MinimumStoreSize,
MAX(TRY_CONVERT(INT, Size)) AS MaximumStoreSize,
AVG(TRY_CONVERT(FLOAT, Size)) AS AverageStoreSize
FROM dbo.stg_Stores;

--Sales data Structure
SELECT MIN(TRY_CONVERT(DATE, Date)) AS FirstSalesDate,
MAX(TRY_CONVERT(DATE, Date)) AS LastSalesDate,
COUNT(DISTINCT Date) AS TotalWeeks
FROM dbo.stg_Train;

--Holiday distribution

SELECT IsHoliday, COUNT(DISTINCT Date) AS NumberOfWeeks
FROM dbo.stg_Train
GROUP BY IsHoliday
ORDER BY IsHoliday;

--Validate Holiday cinsistency across datasets

SELECT COUNT(*) AS HolidayMismatches
FROM dbo.stg_Train t
JOIN dbo.stg_Features F
ON t.Store = f.Store
AND t.Date = f.Date
WHERE UPPER(TRIM(t.IsHoliday)) <> UPPER(TRIM(f.IsHoliday));

--Store-date coverage

SELECT Store, COUNT(DISTINCT Date) AS AvailableWeeks
FROM dbo.stg_Train
GROUP BY Store
ORDER BY Store;