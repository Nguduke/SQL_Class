SELECT 
		s.SalesmanID,
		s.FirstName AS 'Salesman_Name',
		c.CustomerID,
		c.FirstName AS 'Customer_Name',
		s.City
FROM Customers c
JOIN SalesPersons s
ON c.city = s.city