--SELECT FirstName, LastName, Gender, Salary,
--COUNT(Gender) OVER(PARTITION BY Gender) AS TotalGender
--FROM SQLClass.dbo.EmployeeDemographics d
--JOIN SQLClass.dbo.EmployeeSalary s
--ON d.EmployeeID = s.EmployeeID 

--SELECT Gender, COUNT(Gender) AS totalgender
--FROM SQLClass.dbo.EmployeeDemographics d
--JOIN SQLClass.dbo.EmployeeSalary s
--ON d.EmployeeID = s.EmployeeID 
--GROUP BY Gender



---->CTE(COMMON TABLE EXPRESSION)
--WITH CTE_Employee AS
--(SELECT FirstName, Gender, Salary,
--COUNT(Gender) OVER(PARTITION BY Gender) as TotalGender,
--AVG(Salary) OVER(PARTITION BY Gender) as AvgSalary
--FROM SQLClass.dbo.EmployeeDemographics d
--JOIN SQLClass.dbo.EmployeeSalary s
--ON d.EmployeeID = s.EmployeeID
--WHERE s.Salary > '45000'
--)
--SELECT *
--FROM CTE_Employee 

-->TEMP(temporary) TABLE
--CREATE TABLE #temp_Employee(
--EmployeeID   int,
--JobTitle  varchar(50),
--Salary  int,
--)

--INSERT INTO #temp_Employee VALUES
--('1001', 'HR', '45000')
--SELECT * FROM #temp_Employee

--INSERT INTO #temp_Employee
--SELECT *
--FROM SQLClass.dbo.EmployeeSalary

--SELECT *
--FROM #temp_Employee

--CREATE TABLE #temp_Employee2
--(JobTitle   varchar(50),
--EmployeePerJob  int,
--AvgAge   int,
--AvgSalary   int
--)

--INSERT INTO #temp_Employee2
--SELECT JobTitle, COUNT(JobTitle), Avg(Age), Avg(Salary)
--FROM SQLClass.dbo.EmployeeDemographics e
--JOIN SQLClass.dbo.EmployeeSalary s
--ON e.EmployeeID = s.EmployeeID
--GROUP BY JobTitle

--SELECT *
--FROM #temp_Employee2


-->SELECT * FROM runners WHERE id NOT IN (SELECT winner_id FROM races WHERE winner_id IS NOT NULL)


--CREATE TABLE test_a (id  numeric);
--CREATE TABLE test_b(id  numeric);

--insert into test_a values
--(10),
--(20),
--(30),
--(40),
--(50)

--insert into test_b values
--(10),
--(30),
--(50)

--SELECT *
--FROM test_a 
--except
--SELECT *
--FROM test_b 

CREATE TABLE runners 
(id int,
name  varchar(50)
)

CREATE TABLE races
(id  int,
event  varchar(50),
winner_id  int
)

INSERT INTO runners VALUES
(1, 'John Doe'),
(2, 'Jane Doe'),
(3, 'Alice Jones'),
(4, 'Bobby Louis'),
(5, 'Lisa Romero')
SELECT * FROM runners 


INSERT INTO races VALUES
(1, '100m dash', 2),
(2, '500m dash', 3),
(3, 'cross-country', 2),
(4, 'triathalon', NULL) 
SELECT * FROM races

SELECT * 
FROM runners 
WHERE id NOT IN(SELECT winner_id FROM races) 

SELECT * FROM runners WHERE id NOT IN (SELECT winner_id FROM races WHERE winner_id IS NOT NULL)