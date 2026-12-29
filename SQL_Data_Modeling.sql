use Project_MarketingAnalytics

select top 2* from customers
select top 2* from geography

create OR ALTER view Dim_Customers AS
select cst.CustomerID , cst.CustomerName,
	   cst.Email, cst.Age , cst.Gender ,
	   case
	   WHEN cst.Age BETWEEN 18 AND 25 THEN '18-25'
       WHEN cst.Age BETWEEN 26 AND 35 THEN '26-35'
       WHEN cst.Age BETWEEN 36 AND 50 THEN '36-50'
       WHEN cst.Age > 50 THEN '50+'
	else 'Unknown' End As AgeGroup,
	   cst.GeographyID, geo.Country, geo.City

from customers cst
left join geography geo
on geo.GeographyID = cst.GeographyID

------------------------------------------------
select top 2* from products
select Min(price) , Max(Price) from products

create OR ALTER view Dim_Products AS
select ProductID , ProductName,
	   Category, Price ,
	   case
	   WHEN Price < 100 THEN 'Budget (< 100)'
       WHEN Price BETWEEN 100 AND 250 THEN 'Mid-Range (100-250)'
       WHEN Price > 250 THEN 'Premium (> 250)'
	  else 'Unknown' End As PriceTier
from products;

---------------------------------------------------------
CREATE OR ALTER VIEW Dim_Date AS
WITH Numbers AS (
    SELECT TOP (DATEDIFF(DAY, '2023-01-01', '2025-12-31') + 1)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) - 1 AS DayOffset
    FROM sys.all_objects a
    CROSS JOIN sys.all_objects b
),
Dates AS (
    SELECT DATEADD(DAY, DayOffset, CAST('2023-01-01' AS DATE)) AS FullDate
    FROM Numbers
)
SELECT
    FullDate AS DateKey,
    YEAR(FullDate) AS Year,
    DATEPART(QUARTER, FullDate) AS Quarter,
    MONTH(FullDate) AS Month,
    DATENAME(MONTH, FullDate) AS MonthName,
    FORMAT(FullDate, 'yyyy-MM') AS YearMonth,
    DATEPART(WEEKDAY, FullDate) AS DayOfWeekNumber,
    DATENAME(WEEKDAY, FullDate) AS DayName
FROM Dates;

--------------------------------------------------------
select top 2* from customer_journey

CREATE or alter VIEW Fact_Customer_Journey AS
SELECT
    JourneyID, CustomerID, ProductID,
    CAST(VisitDate AS DATE) AS VisitDate,
    Stage, Action, Duration
FROM customer_journey;

select top 10* from Fact_Customer_Journey

----------------------------------------------------
select top 2* from engagement_data

CREATE Or alter VIEW Fact_Engagement AS
SELECT
    EngagementID, ContentID,
    CampaignID, ProductID,
    CAST(EngagementDate AS DATE) AS EngagementDate,
    Likes, Views, Clicks,
    case
    when lower(ContentType) = 'socialmedia' THEN 'Social Media'
    else ContentType
    end as ContentType
FROM engagement_data

select top 10* from Fact_Engagement

----------------------------------------------------
select top 2* from customer_reviews

CREATE or alter VIEW Fact_Reviews AS
SELECT
    ReviewID, CustomerID, ProductID,
    CAST(ReviewDate AS DATE) AS ReviewDate,
    Rating, ReviewText
FROM customer_reviews

select top 10* from Fact_Reviews

------------------------------------
SELECT 'Dim_Customers' AS ViewName, COUNT(*) AS Rows FROM Dim_Customers
UNION ALL
SELECT 'Dim_Products', COUNT(*) FROM Dim_Products
UNION ALL
SELECT 'Dim_Date', COUNT(*) FROM Dim_Date
UNION ALL
SELECT 'Fact_Customer_Journey', COUNT(*) FROM Fact_Customer_Journey
UNION ALL
SELECT 'Fact_Engagement', COUNT(*) FROM Fact_Engagement
UNION ALL
SELECT 'Fact_Reviews', COUNT(*) FROM Fact_Reviews;


