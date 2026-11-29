USE Hospital;
GO

SELECT
    d.[Name] + N' ' + d.Surname AS FullName,
    s.[Name] AS SpecializationName
FROM dbo.Doctors AS d,
     dbo.DoctorsSpecializations AS ds,
     dbo.Specializations AS s
WHERE d.Id = ds.DoctorId
  AND ds.SpecializationId = s.Id;

SELECT
    d.Surname,
    d.Salary + d.Premium AS TotalSalary
FROM dbo.Doctors AS d
WHERE d.Id NOT IN (
    SELECT v.DoctorId
    FROM dbo.Vacations AS v
    WHERE GETDATE() BETWEEN v.StartDate AND v.EndDate
);

SELECT
    w.[Name] AS WardName
FROM dbo.Wards AS w,
     dbo.Departments AS dep
WHERE w.DepartmentId = dep.Id
  AND dep.[Name] = N'Intensive Treatment';

SELECT DISTINCT
    dep.[Name] AS DepartmentName
FROM dbo.Departments AS dep,
     dbo.Donations AS don,
     dbo.Sponsors AS sp
WHERE dep.Id = don.DepartmentId
  AND don.SponsorId = sp.Id
  AND sp.[Name] = N'Umbrella Corporation';

SELECT
    dep.[Name] AS DepartmentName,
    sp.[Name] AS SponsorName,
    don.Amount,
    don.[Date]
FROM dbo.Donations AS don,
     dbo.Departments AS dep,
     dbo.Sponsors AS sp
WHERE don.DepartmentId = dep.Id
  AND don.SponsorId = sp.Id
  AND don.[Date] >= DATEADD(MONTH, -1, GETDATE())
  AND don.[Date] <= GETDATE();

SELECT DISTINCT
    sp.[Name] AS SponsorName
FROM dbo.Sponsors AS sp
WHERE sp.Id IN (
    SELECT don.SponsorId
    FROM dbo.Donations AS don
    WHERE don.DepartmentId = (
        SELECT dep.Id
        FROM dbo.Departments AS dep
        WHERE dep.[Name] = N'Intensive Treatment'
    )
);

SELECT DISTINCT
    dep.[Name] AS DepartmentName,
    don.Amount
FROM dbo.Departments AS dep,
     dbo.Donations AS don
WHERE dep.Id = don.DepartmentId
  AND don.Amount > 100000;

SELECT
    d.[Name] + N' ' + d.Surname AS FullName,
    d.Salary,
    d.Premium
FROM dbo.Doctors AS d
WHERE d.Premium = 0;