---->1
--SELECT *
--FROM Sales_analysis

---->2
--SELECT product_name, unit_price
--FROM  Products_information

---->3
--SELECT sale_id, sale_date
--FROM Sales_analysis 

---->4
--SELECT sale_id, total_price
--FROM Sales_analysis
--WHERE total_price > $100

---->5
--SELECT *
--FROM Products_information
--WHERE category = 'Electronics'

---->6
--SELECT sale_id, total_price
--FROM Sales_analysis
--WHERE sale_date = 'January 3, 2024'


-->8
SELECT SUM(total_price) AS Revenue_Generated
FROM Sales_analysis

-->9
SELECT AVG(unit_price) AS AVG_products
FROM Products_information

-->10
ALTER TABLE Sales_analysis
ALTER COLUMN quantity_sold int

SELECT SUM(quantity_sold) AS Total_quantity
FROM Sales_analysis

-->11
SELECT sale_date, COUNT(sale_date) AS sales_per_day
FROM Sales_analysis
group by sale_date 

-->12
SELECT product_name, unit_price 
FROM Products_information
WHERE product_id = 100

-->13
SELECT sale_id
	,p.product_id
	,s.total_price AS Total_price
FROM Sales_analysis s
JOIN Products_information p 
ON s.sale_id = p.product_id
WHERE quantity_sold > 4 

-->14
SELECT product_name, unit_price
FROM Products_information
ORDER BY unit_price DESC;

-->15
ALTER TABLE Sales_analysis
ALTER COLUMN total_price decimal(10,2) 

SELECT DISTINCT total_price
FROM Sales_analysis

-->16
SELECT AVG(total_price) AS AVG_TOTAL
FROM Sales_analysis

-->17

SELECT sale_id, sale_date
FROM Sales_analysis


-->18
SELECT SUM(unit_price) AS Revenue_for_elect
FROM Products_information
WHERE category = 'Electronics'

-->19
SELECT product_name, unit_price
FROM Products_information
FILTER WHERE unit_price BETWEEN $20 AND $600

-->20
SELECT product_name, category
FROM Products_information
ORDER BY category ASC