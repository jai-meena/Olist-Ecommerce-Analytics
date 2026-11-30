
USE Olist_Ecommerce_Analytics;
GO

-- 1. Total Geolocation Records
SELECT
    COUNT(*) AS total_records
FROM dbo.olist_geolocation_dataset;


-- 2. NULL Values Check
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN geolocation_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS zip_null,
    SUM(CASE WHEN geolocation_lat IS NULL THEN 1 ELSE 0 END) AS latitude_null,
    SUM(CASE WHEN geolocation_lng IS NULL THEN 1 ELSE 0 END) AS longitude_null,
    SUM(CASE WHEN geolocation_city IS NULL THEN 1 ELSE 0 END) AS city_null,
    SUM(CASE WHEN geolocation_state IS NULL THEN 1 ELSE 0 END) AS state_null
FROM dbo.olist_geolocation_dataset;


-- 3. Geolocation Coordinates Summary
SELECT
    MIN(geolocation_lat) AS minimum_latitude,
    MAX(geolocation_lat) AS maximum_latitude,
    MIN(geolocation_lng) AS minimum_longitude,
    MAX(geolocation_lng) AS maximum_longitude
FROM dbo.olist_geolocation_dataset;


-- 4. Invalid Latitude and Longitude Check
SELECT
    SUM(CASE WHEN geolocation_lat < -90 OR geolocation_lat > 90
        THEN 1 ELSE 0 END) AS invalid_latitude,
    SUM(CASE WHEN geolocation_lng < -180 OR geolocation_lng > 180
        THEN 1 ELSE 0 END) AS invalid_longitude
FROM dbo.olist_geolocation_dataset;


-- 5. Geolocation Distribution by State
SELECT
    geolocation_state,
    COUNT(*) AS total_records
FROM dbo.olist_geolocation_dataset
GROUP BY geolocation_state
ORDER BY total_records DESC;


-- 6. Geolocation Distribution by City
SELECT
    geolocation_city,
    COUNT(*) AS total_records
FROM dbo.olist_geolocation_dataset
GROUP BY geolocation_city
ORDER BY total_records DESC;


-- 7. ZIP Code Prefix Summary
SELECT
    MIN(geolocation_zip_code_prefix) AS minimum_zip,
    MAX(geolocation_zip_code_prefix) AS maximum_zip,
    COUNT(DISTINCT geolocation_zip_code_prefix) AS unique_zip_prefixes
FROM dbo.olist_geolocation_dataset;


-- 8. Blank City and State Check
SELECT
    SUM(CASE WHEN LTRIM(RTRIM(geolocation_city)) = ''
        THEN 1 ELSE 0 END) AS blank_city,
    SUM(CASE WHEN LTRIM(RTRIM(geolocation_state)) = ''
        THEN 1 ELSE 0 END) AS blank_state
FROM dbo.olist_geolocation_dataset;


-- 9. Non-Positive ZIP Prefix Check
SELECT
    COUNT(*) AS invalid_zip_prefixes
FROM dbo.olist_geolocation_dataset
WHERE geolocation_zip_code_prefix <= 0;


-- 10. Geolocation Records with NULL Coordinates

SELECT
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
FROM dbo.olist_geolocation_dataset
WHERE geolocation_lat IS NULL
   OR geolocation_lng IS NULL;

   -- 11. Duplicate Geolocation Records Check

SELECT
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    COUNT(*) AS duplicate_count
FROM dbo.olist_geolocation_dataset
GROUP BY
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

-- 13. Count of ZIP Prefixes Having Multiple Coordinate Records

SELECT
    COUNT(*) AS zip_prefixes_with_multiple_coordinates
FROM (
    SELECT geolocation_zip_code_prefix
    FROM dbo.olist_geolocation_dataset
    GROUP BY geolocation_zip_code_prefix
    HAVING COUNT(*) > 1
) AS zip_summary;