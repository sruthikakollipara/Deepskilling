DELIMITER $$

CREATE FUNCTION fn_CalculateAnnualSalary(Salary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN Salary * 12;
END $$

DELIMITER ;
SELECT EmployeeID,
FirstName,
Salary,
fn_CalculateAnnualSalary(Salary) AS AnnualSalary
FROM Employees;
SELECT *
FROM Employees
WHERE DepartmentID=2;

DELIMITER $$

CREATE FUNCTION fn_CalculateBonus(Salary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN Salary*0.10;
END $$

DELIMITER ;

SELECT EmployeeID,
FirstName,
Salary,
fn_CalculateBonus(Salary) AS Bonus
FROM Employees;

DROP FUNCTION IF EXISTS fn_CalculateBonus;

DELIMITER $$

CREATE FUNCTION fn_CalculateBonus(Salary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN Salary*0.15;
END $$

DELIMITER ;

SELECT EmployeeID,
FirstName,
Salary,
fn_CalculateBonus(Salary) AS Bonus
FROM Employees;

DROP FUNCTION fn_CalculateBonus;
SHOW FUNCTION STATUS
WHERE Db='EmployeeManagement';

SELECT EmployeeID,
FirstName,
fn_CalculateAnnualSalary(Salary) AS AnnualSalary
FROM Employees;

SELECT EmployeeID,
FirstName,
fn_CalculateAnnualSalary(Salary) AS AnnualSalary
FROM Employees
WHERE EmployeeID=5;

SELECT *
FROM Employees
WHERE DepartmentID=3;

DELIMITER $$

CREATE FUNCTION fn_CalculateBonus(Salary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN Salary*0.15;
END $$

DELIMITER ;

DELIMITER $$

CREATE FUNCTION fn_CalculateTotalCompensation(Salary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN fn_CalculateAnnualSalary(Salary)+fn_CalculateBonus(Salary);
END $$

DELIMITER ;

SELECT EmployeeID,
FirstName,
fn_CalculateTotalCompensation(Salary) AS TotalCompensation
FROM Employees;

DROP FUNCTION IF EXISTS fn_CalculateTotalCompensation;

DELIMITER $$

CREATE FUNCTION fn_CalculateTotalCompensation(Salary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN (Salary*12)+(Salary*0.20);
END $$

DELIMITER ;
SELECT EmployeeID,
FirstName,
fn_CalculateTotalCompensation(Salary) AS TotalCompensation
FROM Employees;