USE Academy2;
GO

SELECT
	t.[Name] AS TeacherName,
	t.Surname AS TeacherSurname,
	g.[Name] AS GroupName
FROM dbo.Teachers AS t,
	dbo.Groups AS g;

SELECT
    f.[Name] AS FacultyName
FROM dbo.Faculties AS f
WHERE f.Financing < (
    SELECT SUM(d.Financing)
    FROM dbo.Departments AS d
    WHERE d.FacultyId = f.Id
);

SELECT
    c.Surname AS CuratorSurname,
    g.[Name] AS GroupName
FROM dbo.Curators AS c,
     dbo.GroupsCurators AS gc,
     dbo.Groups AS g
WHERE c.Id = gc.CuratorId
  AND gc.GroupId = g.Id;

SELECT DISTINCT
    t.Surname AS TeacherSurname
FROM dbo.Teachers AS t,
     dbo.Lectures AS l,
     dbo.GroupsLectures AS gl,
     dbo.Groups AS g
WHERE t.Id = l.TeacherId
  AND l.Id = gl.LectureId
  AND gl.GroupId = g.Id
  AND g.[Name] = N'P107';

SELECT DISTINCT
    t.Surname AS TeacherSurname,
    f.[Name] AS FacultyName
FROM dbo.Teachers AS t,
     dbo.Lectures AS l,
     dbo.GroupsLectures AS gl,
     dbo.Groups AS g,
     dbo.Departments AS d,
     dbo.Faculties AS f
WHERE t.Id = l.TeacherId
  AND l.Id = gl.LectureId
  AND gl.GroupId = g.Id
  AND g.DepartmentId = d.Id
  AND d.FacultyId = f.Id;

SELECT
    d.[Name] AS DepartmentName,
    g.[Name] AS GroupName
FROM dbo.Departments AS d,
     dbo.Groups AS g
WHERE d.Id = g.DepartmentId;

SELECT DISTINCT
    s.[Name] AS SubjectName
FROM dbo.Subjects AS s,
     dbo.Lectures AS l,
     dbo.Teachers AS t
WHERE s.Id = l.SubjectId
  AND l.TeacherId = t.Id
  AND t.[Name] = N'Samantha'
  AND t.Surname = N'Adams';

SELECT DISTINCT
    d.[Name] AS DepartmentName
FROM dbo.Departments AS d,
     dbo.Groups AS g,
     dbo.GroupsLectures AS gl,
     dbo.Lectures AS l,
     dbo.Subjects AS s
WHERE d.Id = g.DepartmentId
  AND g.Id = gl.GroupId
  AND gl.LectureId = l.Id
  AND l.SubjectId = s.Id
  AND s.[Name] = N'Database Theory';

SELECT
    g.[Name] AS GroupName
FROM dbo.Groups AS g,
     dbo.Departments AS d,
     dbo.Faculties AS f
WHERE g.DepartmentId = d.Id
  AND d.FacultyId = f.Id
  AND f.[Name] = N'Computer Science';

SELECT
    g.[Name] AS GroupName,
    f.[Name] AS FacultyName
FROM dbo.Groups AS g,
     dbo.Departments AS d,
     dbo.Faculties AS f
WHERE g.DepartmentId = d.Id
  AND d.FacultyId = f.Id
  AND g.[Year] = 5;

SELECT
    t.Surname AS TeacherSurname,
    s.[Name] AS SubjectName,
    g.[Name] AS GroupName
FROM dbo.Teachers AS t,
     dbo.Lectures AS l,
     dbo.Subjects AS s,
     dbo.GroupsLectures AS gl,
     dbo.Groups AS g
WHERE t.Id = l.TeacherId
  AND l.SubjectId = s.Id
  AND l.Id = gl.LectureId
  AND gl.GroupId = g.Id
  AND l.LectureRoom = N'B103';