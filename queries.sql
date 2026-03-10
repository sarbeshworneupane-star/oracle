/* Clean start: drop tables if exist */
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE employee';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE department';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

/* Create department table */
CREATE TABLE department (
    DepartmentID VARCHAR2(20) PRIMARY KEY,
    DepartmentName VARCHAR2(50)
);

/* Insert departments */
INSERT INTO department VALUES ('D01','Software Engineering');
INSERT INTO department VALUES ('D02','HR');
INSERT INTO department VALUES ('D03','Finance');

/* Create employee table */
CREATE TABLE employee (
    EmployeeID VARCHAR2(20) PRIMARY KEY,
    FirstName VARCHAR2(20),
    LastName VARCHAR2(20),
    Gender CHAR(1),
    DepartmentID VARCHAR2(20),
    Salary NUMBER(10)
);

/* Insert employees */
INSERT INTO employee VALUES ('E01','Alice','Shrestha','F','D01',500000);
INSERT INTO employee VALUES ('E02','Ramesh','Rai','M','D01',600000);
INSERT INTO employee VALUES ('E03','Sita','Maharjan','F','D02',400000);
INSERT INTO employee VALUES ('E04','Binod','Khatri','M','D04',450000); -- Dept not exists

COMMIT;

/* 1. INNER JOIN - only matching departments */
SELECT e.EmployeeID, e.FirstName, e.LastName, d.DepartmentName
FROM employee e
INNER JOIN department d
ON e.DepartmentID = d.DepartmentID;

/* 2. LEFT JOIN - all employees, even without department */
SELECT e.EmployeeID, e.FirstName, e.LastName, d.DepartmentName
FROM employee e
LEFT JOIN department d
ON e.DepartmentID = d.DepartmentID;

/* 3. RIGHT JOIN - all departments, even if no employees */
SELECT e.EmployeeID, e.FirstName, d.DepartmentName
FROM employee e
RIGHT JOIN department d
ON e.DepartmentID = d.DepartmentID;

/* 4. FULL OUTER JOIN - all employees and all departments */
SELECT e.EmployeeID, e.FirstName, d.DepartmentName
FROM employee e
FULL OUTER JOIN department d
ON e.DepartmentID = d.DepartmentID;

/* 5. CROSS JOIN - Cartesian product */
SELECT e.FirstName, d.DepartmentName
FROM employee e
CROSS JOIN department d;