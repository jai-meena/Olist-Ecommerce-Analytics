USE Olist_Ecommerce_Analytics;
GO

-- EXACT GEOLOCATION DUPLICATE VALIDATION

WITH Duplicate_Check AS
(
    SELECT
        geolocation_zip_code_prefix,
        geolocation_lat,
        geolocation_lng,
        geolocation_city,
        geolocation_state,
        COUNT(*) AS Row_Count
    FROM dbo.olist_geolocation_dataset
    GROUP BY
        geolocation_zip_code_prefix,
        geolocation_lat,
        geolocation_lng,
        geolocation_city,
        geolocation_state
)
SELECT
    SUM(Row_Count) AS Total_Rows,
    COUNT(*) AS Unique_Rows,
    SUM(CASE WHEN Row_Count > 1 THEN 1 ELSE 0 END) AS Duplicate_Groups,
    SUM(CASE WHEN Row_Count > 1 THEN Row_Count - 1 ELSE 0 END) AS Extra_Duplicate_Rows
FROM Duplicate_Check;


-- GEOLOCATION DUPLICATE ROW SAMPLES

SELECT TOP 20
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state,
    COUNT(*) AS Duplicate_Count
FROM dbo.olist_geolocation_dataset
GROUP BY
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
HAVING COUNT(*) > 1
ORDER BY COUNT(*) DESC;


-- GEOLOCATION STRICT DUPLICATE VALIDATION

WITH Duplicate_Check AS
(
    SELECT
        geolocation_zip_code_prefix COLLATE Latin1_General_100_BIN2 AS zip_code,
        geolocation_lat,
        geolocation_lng,
        geolocation_city COLLATE Latin1_General_100_BIN2 AS city,
        geolocation_state COLLATE Latin1_General_100_BIN2 AS state,
        COUNT(*) AS Row_Count
    FROM dbo.olist_geolocation_dataset
    GROUP BY
        geolocation_zip_code_prefix COLLATE Latin1_General_100_BIN2,
        geolocation_lat,
        geolocation_lng,
        geolocation_city COLLATE Latin1_General_100_BIN2,
        geolocation_state COLLATE Latin1_General_100_BIN2
)
SELECT
    SUM(Row_Count) AS Total_Rows,
    COUNT(*) AS Unique_Rows,
    SUM(CASE WHEN Row_Count > 1 THEN 1 ELSE 0 END) AS Duplicate_Groups,
    SUM(CASE WHEN Row_Count > 1 THEN Row_Count - 1 ELSE 0 END) AS Extra_Duplicate_Rows
FROM Duplicate_Check;