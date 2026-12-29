select TABLE_NAME
from INFORMATION_SCHEMA.TABLES
order by TABLE_NAME

select top 5* from geography;
select count(*) As Rows from geography; --> 10

select count(distinct GeographyID) as geography from geography; --> 10
select count(distinct Country) as Countries from geography; --> 10
select count(distinct City) as Cities from geography; --> 10

SELECT
    SUM(CASE WHEN GeographyID IS NULL OR Country IS NULL OR City IS NULL THEN 1 ELSE 0 END) AS Nulls,
    SUM(CASE WHEN Country <> TRIM(Country) OR Country LIKE '%  %' OR City <> TRIM(City) OR City LIKE '%  %' THEN 1 ELSE 0 END) AS DirtyText
FROM geography;

SELECT *
FROM geography
ORDER BY GeographyID;