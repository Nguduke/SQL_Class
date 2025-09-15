/*
CASE
*/

--SELECT FirstName, LastName, JobTitle, Salary,
--CASE 
--	WHEN JobTitle = 'CEO' THEN Salary + (Salary * 0.30)
--	WHEN JobTitle = 'CFO' THEN Salary + (Salary * .25)
--	WHEN JobTItle = 'CMO' THEN Salary + (Salary * .20)
--	WHEN JobTitle = 'Manager' THEN Salary + (Salary * .15)
--	WHEN JobTitle = 'President' Then Salary + (Salary * .10)
--	ELSE Salary + (Salary * .05)
--END AS SalaryRaise
--FROM SQLClass.dbo.EmployeeDemographics d
--JOIN SQLClass.dbo.EmployeeSalary s
--ON d.EmployeeID = s.EmployeeID 

/*
HAVING
*/

--SELECT JobTitle, COUNT(JobTitle) AS TitleCount
--FROM SQLClass.dbo.EmployeeDemographics d
--JOIN SQLClass.dbo.EmployeeSalary s
--ON d.EmployeeID = s.EmployeeID
--GROUP BY JobTitle
--HAVING COUNT(JobTitle) > 1




--SELECT JobTitle, AVG(Salary) AS AVG_SALARY
--FROM SQLClass.dbo.EmployeeDemographics d
--JOIN SQLClass.dbo.EmployeeSalary s
--ON d.EmployeeID = s.EmployeeID
--GROUP BY JobTitle
--HAVING AVG(Salary) > 65000
--ORDER BY AVG(Salary) 

/*
Updating and Deleting Data
*/

--SELECT *
--FROM SQLClass.dbo.EmployeeDemographics


--UPDATE SQLClass.dbo.EmployeeDemographics
--SET Age = 60, Gender = 'Male'
--WHERE FirstName = 'Arum' AND LastName = 'Nasomkpali'

--DELETE FROM SQLClass.dbo.EmployeeDemographics
--WHERE EmployeeID = 1006

--INSERT INTO SQLClass.dbo.EmployeeDemographics (EmployeeID, FirstName, LastName, Age, Gender)
--VALUES (1006, 'Chenille', 'Sakwal', 22, 'Female')

/*
ALIASING Column names
*/

--SELECT LastName AS lname, avg(Age) AS AvgAge, FirstName AS fname
--FROM SQLClass.dbo.EmployeeDemographics
--GROUP BY LastName, Firstname

/*
aliasing table names
*/

SELECT demo.EmployeeID
FROM SQLClass.dbo.EmployeeDemographics AS demo

SELECT d.EmployeeID, s.Salary
FROM SQLClass.dbo.EmployeeDemographics d
JOIN SQLClass.dbo.EmployeeSalary s
ON d.EmployeeID = s.EmployeeID