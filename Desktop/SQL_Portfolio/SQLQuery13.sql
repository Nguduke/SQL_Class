--CREATE TABLE EmployeeErrors (
--EmployeeID varchar(50),
--FirstName varchar(50),
--LastName varchar(50)
--)

--INSERT INTO EmployeeErrors VALUES 
--('1001 ', 'Jim', 'Nwobolo'),
--(' 1002', 'Arum', 'Nasomkpali'),
--('1010', 'FRank', 'Idowu - Fired')

--SELECT *
--FROM EmployeeErrors

---->Using TRIM, LTRIM, RTRIM
--SELECT EmployeeID, TRIM(EmployeeID) AS IDTRIM
--FROM EmployeeErrors

--SELECT EmployeeID, LTRIM(EmployeeID) AS IDTRIM
--FROM EmployeeErrors

--SELECT EmployeeID, RTRIM(EmployeeID) AS IDTRIM
--FROM EmployeeErrors

---->USing Replace
--SELECT LastName, REPLACE(LastName, '- Fired', '') AS LastNameFixed
--from EmployeeErrors

----Using Substring
--SELECT SUBSTRING(FirstName,2,3)
--FROM EmployeeErrors

--SELECT er.FirstName, d.FirstName
--FROM EmployeeErrors er
--JOIN EmployeeDemographics D
--ON er.FirstName = d.FirstName

----Using Upper and Lower 
--SELECT FirstName, Lower(FirstName)
--FROM EmployeeErrors

--SELECT FirstName, UPPER(FirstName)
--FROM EmployeeErrors



-->Stored Procedure 
CREATE PROCEDURE TEST
AS 
SELECT *
FROM EmployeeDemographics

EXEC TEST


CREATE PROCEDURE Temp_Employee 
AS
CREATE TABLE #Temp_Employee (
JobTitle varchar(50),
EmployeePerJob int,
AvgAge int,
AvgSalary
)

INSERT INTO #Temp_Employee
SELECT JobTitle, COUNT(JobTitle), avg(Age), Avg(Salary)
FROM EmployeeDemographics d
JOIN EmployeeSalary s
ON d.EmployeeID = s.EmployeeID
GROUP BY JobTitle

SELECT *
FROM #Temp_Employee

EXEC Temp_Employee 

--subqueries

SELECT *
FROM EmployeeSalary

--subquery in select
select EmployeeID, Salary, (select avg(Salary) from EmployeeSalary) as AllAvgSal
from EmployeeSalary

--with partition by 
select EmployeeID, Salary, avg(Salary) over () as AllAvgSal
from EmployeeSalary

--subquery in from 
select *
from (select EmployeeID, Salary, avg(Salary) over () as AllAvgSal
from EmployeeSalary)

select a.EmployeeID, AllAvgSal
from (select EmployeeID, Salary, avg(Salary) over () as AllAvgSal
from EmployeeSalary) a


--subquery in where
select EmployeeID, JobTitle, Salary
from EmployeeSalary
where EmployeeID in (
select EmployeeID
from EmployeeDemographics
where Age > 30)