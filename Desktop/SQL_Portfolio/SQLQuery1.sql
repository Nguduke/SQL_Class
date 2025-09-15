CREATE TABLE Sales_analysis
(sale_id   int,
quantity_sold   int,
sale_date  date,
total_price  int,
)



CREATE TABLE Products_information
(product_id   int,
product_name  varchar(50),
category   varchar(50),
unit_price  int,
)

INSERT INTO Sales_analysis VALUES
(100, 4, '2024-01-01', $1200),
(101, 3, '2024-01-01', $540),
(102, 2, '2024-01-02', $300),
(103, 3, '2024-01-02', $300),
(104, 4, '2024-01-03', $800),
(105, 5, '2024-01-04', $600)
SELECT * FROM Sales_analysis


INSERT INTO Products_information VALUES
(100, 'Laptop', 'Electronics', $300),
(101, 'Sofa', 'Furniture', $180),
(102, 'Standing Fan', 'Electronics', $150),
(103, 'Center_Table', 'Furniture', $100),
(104, 'Refrigerator', 'Electronics', $200),
(105, 'Gas Cooker', 'Cooking Appliance', $120)
SELECT * FROM Products_information