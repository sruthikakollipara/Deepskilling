USE EmployeeManagement;

CREATE TABLE IF NOT EXISTS AuditLog (
    LogID INT AUTO_INCREMENT PRIMARY KEY,
    Action VARCHAR(100),
    ErrorMessage VARCHAR(500),
    ActionDate DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER $$

CREATE PROCEDURE AddEmployee(
IN FName VARCHAR(50),
IN LName VARCHAR(50),
IN Email VARCHAR(100),
IN Sal DECIMAL(10,2),
IN DeptID INT
)
BEGIN

DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
INSERT INTO AuditLog(Action,ErrorMessage)
VALUES('Add Employee','Error while inserting employee');
END;

INSERT INTO Employees
(FirstName, LastName, DepartmentID, Salary, JoinDate, Email)
VALUES
(FName, LName, DeptID, Sal, CURDATE(), Email);

END $$

DELIMITER ;
CALL AddEmployee(
'David',
'Roy',
'david@test.com',
5000,
1
);

SELECT * FROM AuditLog;

DESCRIBE Employees;
ALTER TABLE Employees
ADD Email VARCHAR(100);

DESCRIBE Employees;
DROP PROCEDURE IF EXISTS AddEmployee;
SELECT * FROM Employees;
DROP PROCEDURE IF EXISTS AddEmployee2;

DELIMITER $$

CREATE PROCEDURE AddEmployee2(
IN FName VARCHAR(50),
IN LName VARCHAR(50),
IN Email VARCHAR(100),
IN Sal DECIMAL(10,2),
IN DeptID INT
)
BEGIN

DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
    INSERT INTO AuditLog(Action, ErrorMessage)
    VALUES ('Add Employee', 'Duplicate/Error');

    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Employee Insert Failed';
END;

INSERT INTO Employees
(FirstName, LastName, DepartmentID, Salary, JoinDate, Email)
VALUES
(FName, LName, DeptID, Sal, CURDATE(), Email);

END $$

DELIMITER ;
CALL AddEmployee2(
'Sam',
'Peter',
'sam@test.com',
5000,
999
);

SELECT * FROM AuditLog;

DROP PROCEDURE IF EXISTS ValidateSalary;

DELIMITER $$

CREATE PROCEDURE ValidateSalary(
IN Sal DECIMAL(10,2)
)
BEGIN

IF Sal <= 0 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Salary must be greater than zero';
END IF;

END $$

DELIMITER ;
CALL ValidateSalary(-500);

DELIMITER $$

CREATE PROCEDURE TransferEmployee(
IN EmpID INT,
IN DeptID INT
)
BEGIN

IF NOT EXISTS (
    SELECT *
    FROM Departments
    WHERE DepartmentID = DeptID
) THEN

    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Department does not exist';
    

END IF;

UPDATE Employees
SET DepartmentID = DeptID
WHERE EmployeeID = EmpID;

END $$

DELIMITER ;

CALL TransferEmployee(5,10);

START TRANSACTION;

INSERT INTO Employees
(FirstName, LastName, DepartmentID, Salary, JoinDate, Email)
VALUES
('AAA','BBB',1,5000,CURDATE(),'aaa@test.com');

ROLLBACK;

SELECT * FROM Employees;
DROP PROCEDURE IF EXISTS CheckSalary;

DELIMITER $$

CREATE PROCEDURE CheckSalary(
IN Sal DECIMAL(10,2)
)
BEGIN

IF Sal < 0 THEN

    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT='Negative salary';

ELSEIF Sal < 1000 THEN

    SIGNAL SQLSTATE '01000'
    SET MESSAGE_TEXT='Salary is very low';

END IF;

END $$

DELIMITER ;
CALL CheckSalary(-100);
CALL CheckSalary(500);