USE Academy4;
GO

SELECT DISTINCT lr.[Name]
FROM Teachers t
JOIN Lectures l ON t.Id = l.TeacherId
JOIN Schedules s ON l.Id = s.LectureId
JOIN LectureRooms lr ON s.LectureRoomId = lr.Id
WHERE t.[Name] = N'Edward'
  AND t.Surname = N'Hopper';

SELECT DISTINCT t.Surname
FROM Assistants a
JOIN Teachers t ON a.TeacherId = t.Id
JOIN Lectures ON t.Id = l.TeacherId 
JOIN GroupsLectures gl ON l.Id = gl.LectureId
JOIN Groups g ON gl.GroupId =g.Id
WHERE g.[Name] = N'F505';

SELECT DISTINCT sub.[Name]
FROM Subjects sub
JOIN Lectures l ON sub.Id = l.SubjectId
JOIN Teachers t ON l.TeacherId = t.Id
JOIN GroupsLectures gl ON l.Id = gl.LectureId
JOIN Groups g ON gl.GroupId =g.Id
WHERE t.[Name] = N'Alex'
  AND t.Surname = N'Carmack'
  AND g.[Year] = 5;

SELECT t.Surname
FROM Teachers t
WHERE NOT EXISTS (
    SELECT 1
    FROM Lectures l
    JOIN Schedules s ON l.Id = s.LectureId
    WHERE l.TeacherId = t.Id
      AND s.DayOfWeek = 1
);

SELECT lr.[Name] AS [LectureRoomName], lr.Building AS [LectureRoomBuilding]
FROM LectureRooms lr
WHERE NOT EXISTS (
    SELECT 1
    FROM Schedules s
    WHERE s.LectureRoomId = lr.Id
      AND s.DayOfWeek = 3
      AND s.[Week] = 2
      AND s.Class = 3
);

SELECT DISTINCT t.[Name] + N' ' + t.Surname AS [FullName]
FROM Teachers t
JOIN Lectures l ON t.Id = l.TeacherId
JOIN GroupsLectures gl ON l.Id = gl.LectureId
JOIN Groups g ON gl.GroupId = g.Id
JOIN Departments d ON g.DepartmentId = d.Id
JOIN Faculties f ON d.FacultyId = f.Id
WHERE f.[Name] = N'Computer Science'
  AND NOT EXISTS (
      SELECT 1
      FROM Curators c
      JOIN GroupsCurators gc ON c.Id = gc.CuratorId
      JOIN Groups g ON gc.GroupId = g.Id
      JOIN Departments d ON g.DepartmentId = d.Id
      WHERE c.TeacherId = t.Id
        AND d.[Name] = N'Software Development'
  );

SELECT Building AS [Building]
FROM Faculties
UNION
SELECT Building
FROM Departments
UNION
SELECT Building
FROM LectureRooms;

SELECT t.[Name] + N' ' + t.Surname AS FullName, N'Dean' AS [Role]
FROM Deans d
JOIN Teachers t ON d.TeacherId = t.Id
UNION ALL
SELECT t.[Name] + N' ' + t.Surname, N'Head'
FROM Heads h
JOIN Teachers t ON h.TeacherId = t.Id
UNION ALL
SELECT [Name] + N' ' + Surname, N'Teacher'
FROM Teachers
UNION ALL
SELECT t.[Name] + N' ' + t.Surname, N'Curator'
FROM Curators c
JOIN Teachers t ON c.TeacherId = t.Id
UNION ALL
SELECT t.[Name] + N' ' + t.Surname, N'Assistant'
FROM Assistants a
JOIN Teachers t ON a.TeacherId = t.Id;

SELECT DISTINCT s.DayOfWeek
FROM Schedules s
JOIN LectureRooms lr ON s.LectureRoomId = lr.Id
WHERE lr.[Name] IN (N'A311', N'A104')
  AND lr.Building = 6;