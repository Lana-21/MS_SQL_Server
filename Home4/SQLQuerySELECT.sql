USE Academy3;
GO

SELECT COUNT(DISTINCT T.Id) AS [Teachers count]
FROM dbo.Departments AS D,
     dbo.Groups AS G,
     dbo.GroupsLectures AS GL,
     dbo.Lectures AS L,
     dbo.Teachers AS T
WHERE D.Id = G.DepartmentId
  AND G.Id = GL.GroupId
  AND GL.LectureId = L.Id
  AND L.TeacherId = T.Id
  AND D.[Name] = N'Software Development';

SELECT COUNT(L.Id) AS [Lectures count]
FROM dbo.Lectures AS L,
     dbo.Teachers AS T
WHERE L.TeacherId = T.Id
  AND T.[Name] = N'Dave'
  AND T.Surname = N'McQueen';

SELECT COUNT(L.Id) AS [Lectures count]
FROM dbo.Lectures AS L
WHERE L.LectureRoom = N'D201';

SELECT L.LectureRoom AS [LectureRoomName], COUNT(L.Id) AS [Lectures count]
FROM dbo.Lectures AS L
GROUP BY L.LectureRoom;

SELECT AVG(T.Salary) AS [Teachers Salary]
FROM dbo.Faculties AS F,
     dbo.Departments AS D,
     dbo.Groups AS G,
     dbo.GroupsLectures AS GL,
     dbo.Lectures AS L,
     dbo.Teachers AS T
WHERE F.Id = D.FacultyId
  AND D.Id = G.DepartmentId
  AND G.Id = GL.GroupId
  AND GL.LectureId = L.Id
  AND L.TeacherId = T.Id
  AND F.[Name] = N'Computer Science'

SELECT AVG(D.Financing) AS [Departments Financing]
FROM dbo.Departments AS D

SELECT T.[Name] + N' ' + T.Surname AS [Teachers FullName], COUNT(DISTINCT L.SubjectId) AS [COUNTSubject]
FROM dbo.Lectures AS L,
     dbo.Teachers AS T
WHERE T.Id = L.TeacherId
GROUP BY T.[Name], T.Surname;

SELECT L.DayOfWeek, COUNT(L.Id) AS [Lectures count]
FROM dbo.Lectures AS L
GROUP BY L.DayOfWeek;

SELECT L.LectureRoom AS [LectureRoomName], COUNT(DISTINCT D.Id) AS [Department count]
FROM dbo.Departments AS D,
     dbo.Groups AS G,
     dbo.GroupsLectures AS GL,
     dbo.Lectures AS L
WHERE D.Id = G.DepartmentId
  AND G.Id = GL.GroupId
  AND GL.LectureId = L.Id
GROUP BY L.LectureRoom;

SELECT F.[Name] AS [FacultiesName], COUNT(DISTINCT S.Id) AS [Subjects count]
FROM dbo.Faculties AS F,
     dbo.Departments AS D,
     dbo.Groups AS G,
     dbo.GroupsLectures AS GL,
     dbo.Lectures AS L,
     dbo.Subjects AS S
WHERE F.Id = D.FacultyId
  AND D.Id = G.DepartmentId
  AND G.Id = GL.GroupId
  AND GL.LectureId = L.Id
  AND L.SubjectId = S.Id
GROUP BY F.[Name];

SELECT T.[Name] AS [TeacherName], L.LectureRoom AS [LectureRoomName], COUNT(*) AS [LectureCount]
FROM dbo.Lectures AS L,
     dbo.Teachers AS T
WHERE L.TeacherId = T.Id
GROUP BY T.[Name], L.LectureRoom
