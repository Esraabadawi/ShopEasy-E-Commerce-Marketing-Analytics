use Project_MarketingAnalytics;

select top 5* from customer_journey;
select count(*) As Rows from customer_journey; --> 4011

select distinct Stage from customer_journey as stages;
select distinct Action from customer_journey as actions;
select distinct YEAR(VisitDate) as Year from customer_journey order by Year; --> 2023,2024,2025
select count(distinct JourneyID) as Journeys from customer_journey;  -->3932
select count(distinct CustomerID) as Customers from customer_journey; --> 100
select count(distinct ProductID) as Products from customer_journey; --> 20

-- Check Nulls
select * from customer_journey
where ProductID IS NULL
  OR JourneyID IS NULL
  OR CustomerID is null
  or VisitDate is null
  or Stage is null
  or Action is null;

select count(*) as Missing_Duration from customer_journey  --> 613
where Duration IS NULL;

select top 10 Duration from customer_journey;

-- Fill Missing Values

select CustomerID , Round(AVG(Duration),0) as Avg_DurationPerCst
from customer_journey
group by CustomerID
order by CustomerID

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'customer_journey';


With Avg_Duration_Per_Cst as(
select CustomerID , Round(AVG(Duration),0) as Avg_DurationPerCst
from customer_journey
where Duration is not null
group by CustomerID)

update j
set j.Duration = d.Avg_DurationPerCst
from customer_journey j
inner join Avg_Duration_Per_Cst d
on d.CustomerID = j.CustomerID
where j.Duration is null;

select count(*) as Missing_Duration from customer_journey  --> 0
where Duration IS NULL;


--- Check Duplicates
SELECT JourneyID, COUNT(*) AS Duplicates
FROM customer_journey
GROUP BY JourneyID
HAVING COUNT(*) > 1
ORDER BY Duplicates DESC;  --> 79

--

WITH DupIDs AS (
    SELECT top 1 JourneyID
    FROM customer_journey
    GROUP BY JourneyID
    HAVING COUNT(*) > 1
)
SELECT cj.*
FROM customer_journey cj
JOIN DupIDs d ON cj.JourneyID = d.JourneyID;

--

WITH RankedRows AS (
    SELECT
        *,
        COUNT(*) OVER (
            PARTITION BY JourneyID, CustomerID, ProductID, Action, Stage, VisitDate, Duration
        ) AS ExactMatchCount
    FROM customer_journey
)
SELECT *
FROM RankedRows
WHERE ExactMatchCount > 1
ORDER BY JourneyID;

---
with duplicates as(
select *,
ROW_NUMBER() over( 
PARTITION BY JourneyID, CustomerID, ProductID, Action, Stage, VisitDate, Duration
            ORDER BY JourneyID) As RowNum
from customer_journey)

delete from duplicates
where RowNum>1

select count(*) as Rows,
COUNT(distinct JourneyID) as Journeys
from customer_journey

SELECT DISTINCT Stage, Action, COUNT(*) AS Cnt
FROM customer_journey
GROUP BY Stage, Action
ORDER BY Stage, Action;

--Normalization

update customer_journey
Set Stage = case
when lower(trim(Stage)) = 'productpage' then 'ProductPage'
Else upper(left(trim(stage),1)) + lower(right(trim(stage),len(trim(Stage))-1))
End


select case
when lower(trim(Stage)) = 'productpage' then 'ProductPage'
Else upper(left(trim(stage),1)) + lower(right(trim(stage),len(trim(Stage))-1))
End as test from customer_journey

Select top 15* from customer_journey

-- =================================================================================

-- Granularity

select CustomerID , ProductID , VisitDate,
count(*) as Rows
from customer_journey
group by CustomerID , ProductID , VisitDate
having count(*)>1

SELECT 
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT JourneyID) AS Distinct_JourneyIDs,
    COUNT(DISTINCT CustomerID) AS Distinct_Customers,
    COUNT(DISTINCT CONCAT(CustomerID, '-', ProductID, '-', CAST(VisitDate AS DATE))) AS Unique_Customer_Product_Day
FROM customer_journey;

----------------------------------------------
SELECT 
    CustomerID,
    ProductID,
    VisitDate,
    COUNT(*) AS Rows,
    COUNT(DISTINCT JourneyID) AS JourneyIDs,
    COUNT(DISTINCT Stage) AS StagesCount,
    COUNT(DISTINCT Action) AS ActionsCount,
    STRING_AGG(CONCAT(Stage, ' (', Action, ')'), ' -- ') AS Journey_Steps
FROM customer_journey
GROUP BY CustomerID, ProductID, VisitDate
HAVING COUNT(*) > 1
ORDER BY Rows DESC;