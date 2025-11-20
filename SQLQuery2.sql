	CREATE DATABASE CompanyDB
	USE CompanyDB
	--TASK2
	CREATE TABLE Departments(
	Id INT PRIMARY KEY IDENTITY(1,1),
	Name NVARCHAR(70) NOT NULL,
	Location NVARCHAR(70) 
	)
	--TASK3
	CREATE TABLE Employees(
	Id INT PRIMARY KEY IDENTITY(1,1),
	FullName NVARCHAR(50) NOT NULL,
	Salary DECIMAL(10,2),
	DepartmentId INT NULL FOREIGN KEY REFERENCES Departments(Id) ON DELETE SET NULL
	)
	--TASK4
	CREATE TABLE Projects(
	Id INT PRIMARY KEY IDENTITY(1,1),
	Title NVARCHAR(70) NOT NULL,
	Budget Decimal(10,2),
	ManagerId INT NULL FOREIGN KEY REFERENCES Employees(Id) ON DELETE SET NULL
	)
	--TASK5
	CREATE TABLE EmployeeProjects(
	EmployeeId INT,
	ProjectId int,
	AssignDate DATE
	PRIMARY KEY(EmployeeId,ProjectId),
	FOREIGN KEY (EmployeeId) REFERENCES Employees(Id) ON DELETE CASCADE,
	FOREIGN KEY(ProjectId) REFERENCES Projects(Id) ON DELETE CASCADE
	)
	--TASK6
	 INSERT INTO Departments(Name,Location)
	 VALUES('IT','Baku'),
	 ('HR','Sumgait'),
	 ('Finance','Quba')

	 INSERT INTO Employees(FullName,Salary,DepartmentId)
	 VALUES('Emin Sadigov',1500,1),
	 ('Vasif Sahbazov',1300,2),
	 ('Ali Mirzayev',2000,3)

	 INSERT INTO Projects(Title,Budget,ManagerId)
	 VALUES('CRM SYSTEM',20000,1),
	 ('HR Portal',50000,2),
	 ('Mobile App',30000,3)

	 INSERT INTO EmployeeProjects(EmployeeId,ProjectId)
	 VALUES(1,2),
	 (2,1),
	 (3,2),
	 (1,3)
	 --TASK7
	 --1
	 DELETE FROM Departments WHERE Id=1
	 SELECT * FROM Employees
	 --2
	 DELETE FROM Employees WHERE Id=2
	Select * FROM Employees
	--3
	DELETE FROM Projects WHERE Id=2
	SELECT * FROM Projects
	--TASK8
	--1
	SELECT d.Name, COUNT(e.Id)
	FROM Departments d
	LEFT JOIN Employees e ON d.Id=e.DepartmentId
	GROUP BY d.Name
	--2
	SELECT e.FullName,p.Title 
	FROM Employees e
	JOIN EmployeeProjects ep ON e.Id=ep.EmployeeId
	JOIN Projects p ON p.Id=ep.ProjectId
	--3
	SELECT 
    p.Title,e.FullName 
    FROM Projects p
	JOIN Employees e ON p.ManagerId = e.Id;
    --4
	SELECT e.* FROM Employees e
	LEFT JOIN EmployeeProjects ep ON e.Id = ep.EmployeeId
	WHERE ep.EmployeeId IS NULL;
	--5
	SELECT * FROM Employees
	WHERE DepartmentId IS NULL;