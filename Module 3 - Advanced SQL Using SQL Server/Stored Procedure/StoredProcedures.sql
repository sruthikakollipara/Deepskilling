CREATE DATABASE EmployeeManagement;
USE EmployeeManagement;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    JoinDate DATE,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Departments VALUES
(1,'HR'),
(2,'Finance'),
(3,'IT'),
(4,'Marketing');

INSERT INTO Employees
(FirstName,LastName,DepartmentID,Salary,JoinDate)
VALUES
('John','Doe',1,5000,'2020-01-15'),
('Jane','Smith',2,6000,'2019-03-22'),
('Michael','Johnson',3,7000,'2018-07-30'),
('Emily','Davis',4,5500,'2021-11-05');
DESCRIBE Employees;
DROP TABLE Employees;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    JoinDate DATE,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Employees
(FirstName,LastName,DepartmentID,Salary,JoinDate)
VALUES
('John','Doe',1,5000,'2020-01-15'),
('Jane','Smith',2,6000,'2019-03-22'),
('Michael','Johnson',3,7000,'2018-07-30'),
('Emily','Davis',4,5500,'2021-11-05');
SELECT * FROM Departments;
INSERT INTO Departments VALUES
(4,'Marketing');
SELECT * FROM Employees;

DELIMITER $$

CREATE PROCEDURE GetAllEmployees()
BEGIN
    SELECT * FROM Employees;
END $$

DELIMITER ;
CALL GetAllEmployees();

DELIMITER $$

CREATE PROCEDURE GetEmployeesByDepartment(IN DeptID INT)
BEGIN
    SELECT *
    FROM Employees
    WHERE DepartmentID = DeptID;
END $$

DELIMITER ;
CALL GetEmployeesByDepartment(1);
CALL GetEmployeesByDepartment(3);
CALL GetEmployeesByDepartment(2);
CALL GetEmployeesByDepartment(4);

DELIMITER $$

CREATE PROCEDURE AddEmployee(
IN FName VARCHAR(50),
IN LName VARCHAR(50),
IN DeptID INT,
IN Sal DECIMAL(10,2),
IN JDate DATE
)
BEGIN
INSERT INTO Employees
(FirstName,LastName,DepartmentID,Salary,JoinDate)
VALUES
(FName,LName,DeptID,Sal,JDate);
END $$

DELIMITER ;
CALL AddEmployee('Robert','Brown',2,6500,'2024-01-10');

SELECT * FROM Employees;

DELIMITER $$

CREATE PROCEDURE UpdateSalary(
IN EmpID INT,
IN NewSalary DECIMAL(10,2)
)
BEGIN
UPDATE Employees
SET Salary=NewSalary
WHERE EmployeeID=EmpID;
END $$

DELIMITER ;

CALL UpdateSalary(5,8000);

SELECT * FROM Employees;

DELIMITER $$

CREATE PROCEDURE DeleteEmployee(
IN EmpID INT
)
BEGIN
DELETE FROM Employees
WHERE EmployeeID=EmpID;
END $$

DELIMITER ;
CALL DeleteEmployee(8);

SELECT * FROM Employees;

DELIMITER $$

CREATE PROCEDURE EmployeeCount()
BEGIN
SELECT COUNT(*) AS TotalEmployees
FROM Employees;
END $$

DELIMITER ;
CALL EmployeeCount();

DELIMITER $$

CREATE PROCEDURE HighestSalary()
BEGIN
SELECT *
FROM Employees
ORDER BY Salary DESC
LIMIT 1;
END $$

DELIMITER ;
CALL HighestSalary();

DELIMITER $$

CREATE PROCEDURE EmployeesJoinedAfter(
IN JDate DATE
)
BEGIN
SELECT *
FROM Employees
WHERE JoinDate>JDate;
END $$

DELIMITER ;
CALL EmployeesJoinedAfter('2020-01-01');

DELIMITER $$

CREATE PROCEDURE EmployeesBySalaryRange(
IN MinSal DECIMAL(10,2),
IN MaxSal DECIMAL(10,2)
)
BEGIN
SELECT *
FROM Employees
WHERE Salary BETWEEN MinSal AND MaxSal;
END $$

DELIMITER ;
CALL EmployeesBySalaryRange(5000,7000);

DELIMITER $$

CREATE PROCEDURE DepartmentEmployeeCount()
BEGIN
SELECT
DepartmentID,
COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY DepartmentID;
END $$

DELIMITER ;
CALL DepartmentEmployeeCount();
DELIMITER $$

CREATE PROCEDURE AverageSalary()
BEGIN
SELECT
AVG(Salary) AS AverageSalary
FROM Employees;
END $$

DELIMITER ;
CALL AverageSalary();