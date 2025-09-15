SELECT product_id, product_name, unit_price
FROM SQLClass.dbo.Products_information
UNION 
SELECT sale_id, sale_date, total_price
FROM SQLClass.dbo.Sales_analysis
ORDER BY unit_price DESC