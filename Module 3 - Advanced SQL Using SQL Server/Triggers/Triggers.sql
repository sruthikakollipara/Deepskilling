CREATE TABLE EmployeeChanges (
    ChangeID INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID INT,
    OldSalary DECIMAL(10,2),
    NewSalary DECIMAL(10,2),
    ChangeDate DATETIME
);

DELIMITER $$

CREATE TRIGGER trg_AfterSalaryUpdate
AFTER UPDATE ON Employees
FOR EACH ROW
BEGIN
    IF OLD.Salary <> NEW.Salary THEN
        INSERT INTO EmployeeChanges
        (EmployeeID,OldSalary,NewSalary,ChangeDate)
        VALUES
        (OLD.EmployeeID,OLD.Salary,NEW.Salary,NOW());
    END IF;
END $$

DELIMITER ;

UPDATE Employees
SET Salary=8500
WHERE EmployeeID=5;

SELECT * FROM EmployeeChanges;

DELIMITER $$

CREATE TRIGGER trg_PreventDelete
BEFORE DELETE
ON Employees
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT='Employee deletion is not allowed';
END $$

DELIMITER ;
DELETE FROM Employees
WHERE EmployeeID=5;
SELECT * FROM Employees;

DROP TRIGGER trg_AfterSalaryUpdate;
DELIMITER $$

CREATE TRIGGER trg_AfterSalaryUpdate
AFTER UPDATE ON Employees
FOR EACH ROW
BEGIN
INSERT INTO EmployeeChanges
(EmployeeID,OldSalary,NewSalary,ChangeDate)
VALUES
(NEW.EmployeeID,OLD.Salary,NEW.Salary,NOW());
END $$

DELIMITER ;

UPDATE Employees
SET Salary=8500
WHERE EmployeeID=5;

SELECT * FROM EmployeeChanges;

DROP TRIGGER trg_AfterSalaryUpdate;

SHOW TRIGGERS;

ALTER TABLE Employees
ADD AnnualSalary DECIMAL(10,2);

DELIMITER $$

CREATE TRIGGER trg_UpdateAnnualSalary
BEFORE UPDATE
ON Employees
FOR EACH ROW
BEGIN
SET NEW.AnnualSalary=NEW.Salary*12;
END $$

DELIMITER ;

UPDATE Employees
SET Salary=9000
WHERE EmployeeID=5;

SELECT EmployeeID,
FirstName,
Salary,
AnnualSalary
FROM Employees;