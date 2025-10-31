SELECT * FROM names;

SELECT * FROM regions;


--Time period of baby names dataset 
select min(year)  start_year,
max(year) end_year
from names;


--Regions in baby names dataset
SELECT COUNT(DISTINCT region) AS total_regions
FROM regions;


-- Top 10 names in a specific year (all genders mixed)
SELECT name, gender, births
FROM names
WHERE year = 1990
ORDER BY births DESC
LIMIT 10;


-- Top 10 male names in 1990
SELECT name, births
FROM names
WHERE year = 1990 AND gender = 'M'
ORDER BY births DESC
LIMIT 10;


-- Top 10 female names in 1990
SELECT name, births
FROM names
WHERE year = 1990 AND gender = 'F'
ORDER BY births DESC
LIMIT 10;


--Most popular names overall
SELECT name, gender, SUM(births) AS total_births
FROM names
GROUP BY name, gender
ORDER BY total_births DESC
LIMIT 20;


--Unique names per year
SELECT name, year, COUNT(DISTINCT name) AS unique_names
FROM names
GROUP BY name, year
ORDER BY year;


--Number of unique names per year
SELECT year, COUNT(DISTINCT name) AS unique_names
FROM names
GROUP BY year
ORDER BY year;


--Top 1o names by region
SELECT name, gender, region, SUM(births) AS total_births
FROM names
LEFT JOIN regions 
ON names.state=regions.state
GROUP BY name,gender,region
ORDER BY total_births DESC 
LIMIT 10;


--No of unique names by region
SELECT name, year, region, COUNT(DISTINCT name) AS unique_names
FROM names
LEFT JOIN regions 
ON names.state=regions.state
GROUP BY name, year, region
ORDER BY year;


--Most popular names by region
SELECT name, gender, region, SUM(births) AS total_births
FROM names
LEFT JOIN regions 
ON names.state=regions.state
GROUP BY name, gender, region
ORDER BY total_births DESC
LIMIT 20;


-- Top 10 male names by region 
SELECT name, region, births
FROM names
LEFT JOIN regions 
ON names.state=regions.state
WHERE gender = 'M'
ORDER BY births DESC
LIMIT 10;


-- Top 10 female names by region 
SELECT name, region, births
FROM names
LEFT JOIN regions 
ON names.state=regions.state
WHERE gender = 'F'
ORDER BY births DESC
LIMIT 10;


--Region with highest number of births
SELECT r.region, SUM(n.births) AS no_of_births
FROM names AS n
JOIN regions AS r
ON n.state = r.state
GROUP BY r.region
ORDER BY no_of_births DESC;