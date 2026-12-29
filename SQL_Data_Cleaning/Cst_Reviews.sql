use Project_MarketingAnalytics;

select TABLE_NAME
from INFORMATION_SCHEMA.TABLES
order by TABLE_NAME

select top 5* from customer_reviews;
select count(*) As Rows from customer_reviews; --> 1363

select distinct Rating from customer_reviews as ratings order by Rating; --> 1 to 5
select distinct YEAR(ReviewDate) as Year from customer_reviews order by Year; --> 2023,2024,2025
select count(distinct ReviewID) as Reviews from customer_reviews;  --> 1363
select count(distinct CustomerID) as Customers from customer_reviews; --> 100
select count(distinct ProductID) as Products from customer_reviews; --> 20

-- Check Nulls
select * from customer_reviews
where ProductID IS NULL
  OR ReviewID IS NULL
  OR CustomerID is null
  or ReviewDate is null
  or Rating is null
  or ReviewText is null

-- Check Spaces
SELECT TOP 10
    ReviewID,
    Rating,
    ReviewText
FROM customer_reviews
WHERE ReviewText LIKE '%  %';

UPDATE customer_reviews
SET ReviewText = TRIM(
    REPLACE(
        REPLACE(
            REPLACE(ReviewText, ' ', '<>'),
        '><', ''),
    '<>', ' ')
)
WHERE ReviewText LIKE '%  %'
   OR ReviewText <> TRIM(ReviewText);


SELECT count(*) as OverSpace
FROM customer_reviews
WHERE ReviewText <> TRIM(ReviewText)
   OR ReviewText LIKE '%  %';


-- Check Duplicates
WITH RankedRows AS (
    SELECT
        *,
        COUNT(*) OVER (
            PARTITION BY CustomerID, ProductID,ReviewDate
        ) AS Duplicates
    FROM customer_reviews
)
SELECT *
FROM RankedRows
WHERE Duplicates > 1
ORDER BY ReviewID;
