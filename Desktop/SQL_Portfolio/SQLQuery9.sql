-->3
SELECT movie_title, box_office
FROM movies
WHERE box_office > 300

-->4
SELECT movie_title, imdb_rating
FROM movies
WHERE 
	 movie_title LIKE '%Go%'

-->5
SELECT movie_title
		,imdb_rating
		,year_released
FROM movies
WHERE year_released < 2001 AND imdb_rating > 9.0

-->6
SELECT movie_title, year_released
FROM movies
WHERE year_released > 1991

-->7
SELECT 
	LTRIM(RTRIM(value)) AS Language
	,COUNT(*) AS Moviecount
FROM movies 
CROSS APPLY STRING_SPLIT(languages, ',')
GROUP BY LTRIM(RTRIM(value))
ORDER BY moviecount DESC


-->8
SELECT 
	year_released
	,LTRIM(RTRIM(value)) AS Language
	,COUNT(*) AS Moviecount
FROM movies
CROSS APPLY STRING_SPLIT(languages, ',') 
GROUP BY year_released, LTRIM(RTRIM(value))
ORDER BY year_released, Language


-->9
SELECT
	LTRIM(RTRIM(value)) AS Language
	,AVG(budget) AS AvgBudget
FROM movies
CROSS APPLY STRING_SPLIT(languages, ',') 
GROUP BY LTRIM(RTRIM(value))
HAVING AVG(budget) > 50.0
ORDER BY AvgBudget DESC


--> 10
SELECT 
	m.movie_title AS Titles
	,d.id
	,d.company_name AS Dist_Company
FROM movies m
JOIN distribution_companies d
ON d.id = m.distribution_company_id
ORDER BY d.id ASC


--SELECT movies.id, movie_title, imdb_rating, year_released, budget, box_office, company_name, languages
--FROM movies
--INNER JOIN distribution_companies
--ON movies.distribution_company_id = distribution_companies.id
--ORDER BY box_office ASC
