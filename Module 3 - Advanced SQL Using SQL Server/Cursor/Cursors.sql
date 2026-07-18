DELIMITER $$

CREATE PROCEDURE ShowEmployees()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE empid INT;
    DECLARE fname VARCHAR(50);
    DECLARE lname VARCHAR(50);

    DECLARE emp_cursor CURSOR FOR
        SELECT EmployeeID, FirstName, LastName
        FROM Employees;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
    SET done = TRUE;

    OPEN emp_cursor;

    read_loop: LOOP

        FETCH emp_cursor
        INTO empid, fname, lname;

        IF done THEN
            LEAVE read_loop;
        END IF;

        SELECT empid AS EmployeeID,
               fname AS FirstName,
               lname AS LastName;

    END LOOP;

    CLOSE emp_cursor;

END $$

DELIMITER ;

CALL ShowEmployees();

SHOW PROCEDURE STATUS
WHERE Db='EmployeeManagement';

CALL ShowEmployees();