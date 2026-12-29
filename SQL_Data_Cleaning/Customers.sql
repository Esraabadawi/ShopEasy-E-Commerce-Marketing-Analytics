use Project_MarketingAnalytics;

select TABLE_NAME
from INFORMATION_SCHEMA.TABLES
order by TABLE_NAME

select top 5* from customers;
select count(*) As Rows from customers; --> 100

select count(distinct CustomerID) as Customers from customers;  --> 100
select count(distinct Email) as Emails from customers; --> 100
select count(distinct Gender) as gender from customers; --> 2
select count(distinct GeographyID) as Geography from customers; --> 10

-- Check Nulls
select * from customers
where CustomerID IS NULL
  OR CustomerName IS NULL
  OR Email is null
  or Gender is null
  or Age is null
  or GeographyID is null

-- Check Spaces
SELECT 
SUM(CASE WHEN Email <> TRIM(Email) OR Email LIKE '% %' THEN 1 ELSE 0 END) AS DirtyEmails,
SUM(CASE WHEN CustomerName <> TRIM(CustomerName) OR CustomerName LIKE '%  %' THEN 1 ELSE 0 END) AS DirtyNames
FROM customers;

--
select Min(Age) as minAge, --> 18
max(Age) as maxAge  --> 69
from customers

--

SELECT DISTINCT Gender, COUNT(*) AS Cnt
FROM customers
GROUP BY Gender;

---
select count(*)
from customers cst
left join geography geo
on geo.GeographyID = cst.GeographyID
where geo.GeographyID is null