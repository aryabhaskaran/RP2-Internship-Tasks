CREATE DATABASE EmpProjectDB;
USE EmpProjectDB;






DROP TABLE Employees;

DROP TABLE department;



CREATE TABLE Department (
    DeptId VARCHAR(10) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL,
    Dept_off VARCHAR(20),
    DeptHead INT
);

INSERT INTO Department (DeptId, DeptName, Dept_off, DeptHead) VALUES
('E-101', 'HR', 'Monday', 105),
('E-102', 'Development', 'Tuesday', 101),
('E-103', 'Hous Keeping', 'Saturday', 103),
('E-104', 'Sales', 'Sunday', 104),
('E-105', 'Purchage', 'Tuesday', 104);


CREATE TABLE Employees (
    EmpId INT PRIMARY KEY,
    EmpName VARCHAR(100) NOT NULL,
    Department VARCHAR(10),
    ContactNo VARCHAR(15),
    EmailId VARCHAR(100),
    EmpHeadId INT,
    FOREIGN KEY (Department) REFERENCES Department(DeptId)
   );
   
ALTER table Employees
add constraint foreign key(EmpHeadId) references Employees(EmpId);
   

INSERT INTO Employees (EmpId, EmpName, Department, ContactNo, EmailId, EmpHeadId) VALUES
(101, 'Isha', 'E-101', '1234567890', 'isha@gmail.com', 105),
(102, 'Priya', 'E-104', '1234567890', 'priya@yahoo.com', 103),
(103, 'Neha', 'E-101', '1234567890', 'neha@gmail.com', 101),
(104, 'Rahul', 'E-102', '1234567890', 'rahul@yahoo.com', 105),
(105, 'Abhishek', 'E-101', '1234567890', 'abhishek@gmail.com', 102);

CREATE TABLE EmpSalary (
    EmpId INT PRIMARY KEY,
    Salary DECIMAL(10,2) NOT NULL,
    IsPermanent VARCHAR(3),
    FOREIGN KEY (EmpId) REFERENCES Employees(EmpId)
);

INSERT INTO EmpSalary (EmpId, Salary, IsPermanent) VALUES
(101, 2000, 'Yes'),
(102, 10000, 'Yes'),
(103, 5000, 'No'),
(104, 1900, 'Yes'),
(105, 2300, 'Yes');

CREATE TABLE Project (
    ProjectId VARCHAR(10) PRIMARY KEY,
    Duration INT NOT NULL
);

INSERT INTO Project (ProjectId, Duration) VALUES
('p-1', 23),
('p-2', 15),
('p-3', 45),
('p-4', 2),
('p-5', 30);

CREATE TABLE Country (
    cid VARCHAR(10) PRIMARY KEY,
    cname VARCHAR(50) NOT NULL
);

INSERT INTO Country (cid, cname) VALUES
('c-1', 'India'),
('c-2', 'USA'),
('c-3', 'China'),
('c-4', 'Pakistan'),
('c-5', 'Russia');

CREATE TABLE Client (
    ClientId VARCHAR(10) PRIMARY KEY,
    ClientName VARCHAR(100) NOT NULL,
    cid VARCHAR(10),
    FOREIGN KEY (cid) REFERENCES Country(cid)
);

INSERT INTO Client (ClientId, ClientName, cid) VALUES
('cl-1', 'ABC Group', 'c-1'),
('cl-2', 'PQR', 'c-1'),
('cl-3', 'XYZ', 'c-2'),
('cl-4', 'tech altum', 'c-3'),
('cl-5', 'mnp', 'c-5');

CREATE TABLE EmployeeProject (
    EmpId INT,
    ProjectId VARCHAR(10),
    ClientId VARCHAR(10),
    StartYear INT,
    EndYear INT,
    PRIMARY KEY (EmpId, ProjectId, ClientId),
    FOREIGN KEY (EmpId) REFERENCES Employees(EmpId),
    FOREIGN KEY (ProjectId) REFERENCES Project(ProjectId),
    FOREIGN KEY (ClientId) REFERENCES Client(ClientId)
);		


INSERT INTO EmployeeProject (EmpId, ProjectId, ClientId, StartYear, EndYear) VALUES
(101, 'p-1', 'cl-1', 2010, 2010),
(102, 'p-2', 'cl-2', 2010, 2012),
(103, 'p-1', 'cl-3', 2013, NULL),
(104, 'p-4', 'cl-1', 2014, 2015),
(105, 'p-4', 'cl-5', 2015, NULL);

DROP table EmployeeProject;

-- 1. List all Employees
SELECT * FROM Employees;

-- 2. List all Departments
SELECT * FROM Department;

-- 3. List all Projects
SELECT * FROM Project;

-- 4. List all Countries
SELECT * FROM Country;

-- 5. List all Clients
SELECT * FROM Client;


-- 6.List all employee salaries


SELECT EmpId, Salary 
FROM EmpSalary;

-- 7.List all employee project details

SELECT * 
FROM EmployeeProject;


-- 8.Select the employees who are not permanent 

SELECT EmpId, Salary, IsPermanent
FROM EmpSalary
WHERE IsPermanent = 'No';


-- 9.Select all employees whose employeehead is 105

SELECT EmpId, EmpName, Department, EmpHeadId
FROM Employees
WHERE EmpHeadId = 105;

-- 10. Select the details of the employee whose name starts with P

SELECT * 
FROM Employees
WHERE EmpName LIKE 'P%';

-- 11. Select the details of the employee who work either for department E-104 or E-102.

SELECT * 
FROM Employees
WHERE Department = 'E-104' OR Department = 'E-102';

SELECT * 
FROM Employees
WHERE Department IN ('E-104','E-102');

Select * from Department;

-- 12. What is the department name for DeptID E-102?

SELECT DeptName
FROM Department
WHERE DeptId = 'E-102';

-- 13. What is total salary that is paid to permanent employees?

Select * from EmpSalary;

Select sum(Salary) from EmpSalary where IsPermanent = 'Yes';

-- 14. How many permanent candidate take salary more than 5000.

SELECT COUNT(*) FROM EmpSalary
WHERE IsPermanent = 'Yes' AND Salary > 5000;

-- 15. Select the detail of employee whose emailId is in gmail.

SELECT * FROM Employees
WHERE EmailId LIKE '%@gmail.com';

-- 16. List name of all employees whose name ends with a.

SELECT EmpId,EmpName FROM Employees
WHERE EmpName LIKE '%a';

-- 17. List the number of employees in each project.

Select * from EmployeeProject;

SELECT ProjectId, COUNT(EmpId) 
FROM EmployeeProject GROUP BY ProjectId;

-- 18. How many project started in year 2010.

SELECT ProjectId,COUNT(ProjectId) 
FROM EmployeeProject WHERE StartYear = 2010 GROUP BY ProjectId;

-- 19. How many project started and finished in the same year.

SELECT ProjectId,COUNT(ProjectId) 
FROM EmployeeProject
WHERE  StartYear = EndYear GROUP BY ProjectId;

-- 20. select the name of the employee whose name's 3rd charactEr is 'h'.

SELECT EmpId, EmpName
FROM Employees WHERE EmpName LIKE '__h%';

-- 21. Fetch the first record from employee project table
Select * from EmployeeProject order by EmpId limit 1;


-- 22. Fetch the first 50% from employee project table

Select * from EmployeeProject order by EmpId limit 3;



-- 23. Display all employees where name not in Isha and Neha

SELECT *
FROM Employees WHERE EmpName NOT IN ('Isha', 'Neha');

-- 24. Display all departments whose Off day is Sunday

SELECT *
FROM Department WHERE Dept_off = 'Sunday';

-- 25. Display only the odd rows from the employee table

SELECT *
FROM Employees WHERE EmpId % 2 = 1;

-- 26. Display the names of all clients in uppercase

select * from Client;


SELECT  ClientId,UPPER(ClientName)
FROM Client;

-- 27. Display the years in which the projects started

SELECT DISTINCT ProjectId,StartYear
FROM EmployeeProject ORDER BY StartYear;

-- 28. Display the first three characters of country name

select substring(cname,1,3) from country;

-- 29. Display the first three characters of country name in uppercase with the title
-- country code

select upper(substring(cname,1,3)) from country;

-- 30. Sort and display employees in the ascending order of their names

SELECT *
FROM Employees ORDER BY EmpName ASC;

-- 31. Sort and display employees in the descending order of their names

SELECT *
FROM Employees ORDER BY EmpName DESC;











				
