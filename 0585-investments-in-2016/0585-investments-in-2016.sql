# Write your MySQL query statement below
SELECT ROUND(SUM(tiv_2016), 2) AS tiv_2016
FROM (
    SELECT *,
           COUNT(*) OVER(PARTITION BY tiv_2015) AS investment_count,
           COUNT(*) OVER(PARTITION BY lat, lon) AS location_count
    FROM Insurance
) t
WHERE investment_count > 1
AND location_count = 1