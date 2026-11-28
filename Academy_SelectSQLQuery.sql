USE Academy;
GO

SELECT Financing, [Name], Id 
FROM dbo.Departments;
SELECT [Name] AS [Group Name], Rating AS [Group Rating] 
FROM dbo.Groups;
SELECT Surname,
    Salary * 100.0 / Premium AS [Salary to Premium (%)],
    Salary * 100.0 / (Salary + Premium) AS [Salary to Total (%)]
FROM dbo.Teachers;
SELECT N'The dean of faculty ' + [Name] + N' is ' + Dean + N'.' AS [Faculty Information] 
FROM dbo.Faculties;
SELECT Surname 
FROM dbo.Teachers 
WHERE IsProfessor = 1 AND Salary > 1050;
SELECT [Name] 
FROM dbo.Departments 
WHERE Financing < 11000 OR Financing > 25000;
SELECT [Name] 
FROM dbo.Faculties 
WHERE [Name] <> N'Computer Science';
SELECT Surname, [Position] 
FROM dbo.Teachers 
WHERE IsProfessor = 0;
SELECT Surname, [Position], Salary, Premium 
FROM dbo.Teachers 
WHERE IsAssistant = 1 AND Premium BETWEEN 160 AND 550;
SELECT Surname, Salary 
FROM dbo.Teachers 
WHERE IsAssistant = 1;
SELECT Surname, [Position] 
FROM dbo.Teachers 
WHERE EmploymentDate < '2000-01-01';
SELECT [Name] AS [Name of Department] 
FROM dbo.Departments 
WHERE [Name] < N'Software Development' ORDER BY [Name];
SELECT Surname 
FROM dbo.Teachers 
WHERE IsAssistant = 1 AND (Salary + Premium) <= 1200;
SELECT [Name] 
FROM dbo.Groups 
WHERE [Year] = 5 AND Rating BETWEEN 2 AND 4;
SELECT Surname 
FROM dbo.Teachers 
WHERE IsAssistant = 1 AND (Salary < 550 OR Premium < 200);