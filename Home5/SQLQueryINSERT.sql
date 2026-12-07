USE Academy4;
GO

INSERT INTO dbo.Teachers ([Name], Surname)
VALUES
    (N'Edward', N'Hopper'),
    (N'Alex', N'Carmack'),
    (N'Grace', N'Hopper'),
    (N'Alan', N'Turing'),
    (N'Ada', N'Lovelace'),
    (N'Linus', N'Torvalds'),
    (N'Margaret', N'Hamilton'),
    (N'Donald', N'Knuth');
INSERT INTO dbo.Deans (TeacherId)
VALUES
    (4);
INSERT INTO dbo.Heads (TeacherId)
VALUES
    (5);
INSERT INTO dbo.Curators (TeacherId)
VALUES
    (5),
    (6);
INSERT INTO dbo.Assistants (TeacherId)
VALUES
    (3),
    (8);
INSERT INTO dbo.Faculties (Building, [Name], DeanId)
VALUES
    (1, N'Computer Science', 1),
    (2, N'Engineering', 1);
INSERT INTO dbo.Departments (Building, [Name], FacultyId, HeadId)
VALUES
    (1, N'Software Development', 1, 1),
    (2, N'Cybersecurity', 1, 1),
    (3, N'Automation', 2, 1);
INSERT INTO dbo.Groups ([Name], [Year], DepartmentId)
VALUES
    (N'F505', 5, 1),
    (N'CS-202', 2, 1),
    (N'SEC-101', 1, 2),
    (N'AUT-301', 3, 3);
INSERT INTO dbo.GroupsCurators (CuratorId, GroupId)
VALUES
    (2, 1),
    (1, 2);
INSERT INTO dbo.Subjects ([Name])
VALUES
    (N'Databases'),
    (N'C# Programming'),
    (N'Network Security'),
    (N'Robotics');
INSERT INTO dbo.LectureRooms (Building, [Name])
VALUES
    (1, N'A311'),
    (1, N'A104'),
    (2, N'D201'),
    (3, N'B302');
INSERT INTO dbo.Lectures (SubjectId, TeacherId)
VALUES
    (1, 1),
    (2, 2),
    (3, 2),
    (1, 3),
    (4, 7),
    (2, 8);
INSERT INTO dbo.GroupsLectures (GroupId, LectureId)
VALUES
    (1, 1),
    (1, 2),
    (1, 4),
    (2, 3),
    (3, 3),
    (4, 5),
    (1, 6);
INSERT INTO dbo.Schedules (Class, DayOfWeek, [Week], LectureId, LectureRoomId)
VALUES
    (1, 2, 1, 1, 1),
    (3, 3, 2, 2, 1),
    (2, 1, 1, 2, 2),
    (4, 4, 2, 3, 3),
    (1, 5, 1, 4, 2),
    (2, 1, 1, 6, 4);