USE Hospital2;
GO

SELECT COUNT(*) AS [WardsCount]
FROM dbo.Wards
WHERE Places > 10;

SELECT D.[Name], COUNT(W.DepartmentId) AS [Number of wards]
FROM dbo.Departments AS D, dbo.Wards AS W
WHERE D.Id = W.DepartmentId
GROUP BY D.[Name];

SELECT D.Building, COUNT(W.DepartmentId) AS [Number of wards]
FROM dbo.Departments AS D, dbo.Wards AS W
WHERE D.Id = W.DepartmentId
GROUP BY D.Building;

SELECT D.[Name], SUM(Doc.Premium) AS [Total premium]
FROM Departments AS D, Wards AS W, DoctorsExaminations AS DE, Doctors AS Doc
WHERE D.Id = W.DepartmentId
  AND W.Id = DE.WardId
  AND DE.DoctorId = Doc.Id
GROUP BY D.[Name];

SELECT D.[Name], COUNT(DISTINCT DE.DoctorId) AS [Number of doctors]
FROM Departments AS D, Wards AS W, DoctorsExaminations AS DE, Doctors AS Doc
WHERE D.Id = W.DepartmentId
  AND W.Id = DE.WardId
  AND DE.DoctorId = Doc.Id
GROUP BY D.[Name]
HAVING COUNT(DISTINCT DE.DoctorId) >= 5;

SELECT COUNT(*) AS [Number of doctors],
    SUM(Doc.Salary + Doc.Premium) AS [Total salary]
FROM dbo.Doctors AS Doc;

SELECT AVG(Doc.Salary + Doc.Premium) AS [Average salary]
FROM dbo.Doctors AS Doc;

SELECT W.[Name] AS [Ward name]
FROM dbo.Wards AS W
WHERE W.Places = (
    SELECT MIN(Places)
    FROM dbo.Wards
);

SELECT D.Building
FROM dbo.Departments AS D, dbo.Wards AS W
WHERE D.Id = W.DepartmentId
  AND D.Building IN (1, 6, 7, 8)
  AND W.Places > 10
GROUP BY D.Building
HAVING SUM(W.Places) > 100;
