SELECT EmployeeDemographics.EmployeeID, FirstName, LastName, Salary, JobTitle
FROM SQLClass.dbo.EmployeeDemographics
RIGHT JOIN SQLClass.dbo.EmployeeSalary
ON EmployeeDemographics.EmployeeID = EmployeeSalary.EmployeeID 