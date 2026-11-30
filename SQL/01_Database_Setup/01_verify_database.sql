USE  Olist_Ecommerce_Analytics;

SELECT
    name,
    database_id,
    create_date
FROM sys.databases
WHERE name = 'Olist_Ecommerce_Analytics';