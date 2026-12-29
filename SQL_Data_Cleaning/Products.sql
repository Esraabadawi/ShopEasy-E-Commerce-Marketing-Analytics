select TABLE_NAME
from INFORMATION_SCHEMA.TABLES
order by TABLE_NAME

select top 5* from products;
select count(*) As Rows from products; --> 20

select count(distinct ProductID) as Products from products; --> 20
select count(distinct ProductName) as ProductNames from products; --> 20
select count(distinct Category) as Categories from products; --> 1

select Category , Count(*) as Cnt
from products
group by Category

SELECT
    SUM(CASE WHEN ProductID IS NULL OR ProductName IS NULL OR Category IS NULL OR Price IS NULL THEN 1 ELSE 0 END) AS Nulls,
    SUM(CASE WHEN ProductName <> TRIM(ProductName) OR ProductName LIKE '%  %' OR Category <> TRIM(Category) OR Category LIKE '%  %' THEN 1 ELSE 0 END) AS DirtyText,
    MIN(Price) AS MinPrice,
    MAX(Price) AS MaxPrice
FROM products;