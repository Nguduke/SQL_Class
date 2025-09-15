CREATE TABLE Sales_analysis
(sale_id   int,
quantity_sold   varchar(50),
sale_date  int,
total_price  int,
)



CREATE TABLE Products_information
(product_id   int,
product_name  varchar(50),
category   varchar(50),
unit_price  int,
)



INSERT INTO Sales_analysis VALUES
(100, 4, 01-01-2024, $1200),
(101, 3, 01-01-2024, $540),
(102, 2, 01-02-2024, $300),
(103, 3, 01-02-2024, $300),
(104, 4, 01-03-2024, $800),
(105, 5, 01-04-2024, $600)
SELECT * FROM Sales_analysis




INSERT INTO Products_information VALUES
(100, 'Laptop', 'Electronics', $300),
(101, 'Sofa', 'Furniture', $180),
(102, 'Standing Fan', 'Electronics', $150),
(103, 'Center_Table', 'Furniture', $100),
(104, 'Refrigerator', 'Electronics', $200),
(105, 'Gas Cooker', 'Cooking Appliance', $120)
SELECT * FROM Products_information