select TABLE_NAME
from INFORMATION_SCHEMA.TABLES
order by TABLE_NAME

select top 5* from engagement_data;
select count(*) As Rows from engagement_data; --> 4623

select count(distinct EngagementID) as UniqueEngagements from engagement_data;--> 4623
select count(distinct ContentID) as Contents from engagement_data; --> 50
select count(distinct ContentType) as ContentTypes from engagement_data; --> 4
select distinct year(EngagementDate) as Years from engagement_data   --> 2023,2024,2025
select count(distinct CampaignID) as Campaigns from engagement_data; --> 20
select count(distinct ProductID) as products from engagement_data --> 20

select ContentType , count(*) as cnt
from engagement_data
group by ContentType

-- Check Nulls
select * from engagement_data
where EngagementID IS NULL
  OR ContentID IS NULL
  OR ContentType is null
  or Likes is null
  or EngagementDate is null
  or CampaignID is null
  or ProductID is null
  or ViewsClicksCombined is null

-- Normalization
Update engagement_data
set ContentType = upper(left(trim(ContentType),1)) + lower(right(ContentType,LEN(ContentType)-1))

select Right(trim(ContentType),LEN(ContentType)-1) from engagement_data
select top 5 * from engagement_data

---

SELECT COUNT(*) AS InvalidCombinedRows
FROM engagement_data
WHERE LEN(TRIM(ViewsClicksCombined)) - LEN(REPLACE(TRIM(ViewsClicksCombined), '-', '')) <> 1;

alter table engagement_data
add Views int,
Clicks int

select top 3 * ,
CHARINDEX('-', ViewsClicksCombined) as _index, 
left(ViewsClicksCombined, 3) as _3Left,
right(ViewsClicksCombined, 3) as _3Right
from engagement_data

Update engagement_data
set ViewsClicksCombined = trim(ViewsClicksCombined),
Views = left(ViewsClicksCombined,CHARINDEX('-',ViewsClicksCombined)-1),
Clicks = right(ViewsClicksCombined, len(ViewsClicksCombined)-CHARINDEX('-',ViewsClicksCombined))

select top 10* from engagement_data

----
select
sum(case when Clicks > Views Then 1 Else 0 end) AS ClicksGreaterThanViews,
sum(case when Likes <0 or Clicks <0 or Views <0 Then 1 Else 0 end) as NegativeValues,
sum(case when p.ProductID is null Then 1 Else 0 End) As UnRelatedProducts
from engagement_data eng
left join products p
on p.ProductID = eng.ProductID

---
ALTER TABLE engagement_data
DROP COLUMN ViewsClicksCombined;

SELECT TOP 5 *
FROM engagement_data;