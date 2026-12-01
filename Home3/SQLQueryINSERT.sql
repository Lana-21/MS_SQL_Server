USE Academy2;
GO

INSERT INTO dbo.Curators ([Name], Surname) VALUES
    (N'Emily', N'Carter'),
    (N'Liam', N'Bennett'),
    (N'Sophia', N'Brooks');
INSERT INTO dbo.Faculties (Financing, [Name]) VALUES
    (250000, N'Computer Science'),
    (180000, N'Natural Sciences'),
    (120000, N'Humanities');
INSERT INTO dbo.Departments (Financing, [Name], FacultyId) VALUES
    (95000, N'Software Development', 1),
    (75000, N'Data Science', 1),
    (65000, N'Chemistry', 2),
    (55000, N'Education', 3);
INSERT INTO dbo.Groups ([Name], [Year], DepartmentId) VALUES
    (N'P107', 1, 1),
    (N'DS201', 2, 2),
    (N'CH305', 3, 3),
    (N'ED402', 4, 4);
INSERT INTO dbo.GroupsCurators (CuratorId, GroupId) VALUES
    (1, 1),
    (2, 2),
    (3, 3),
    (1, 4);
INSERT INTO dbo.Subjects ([Name]) VALUES
    (N'Database Theory'),
    (N'Algorithms and Data Structures'),
    (N'Organic Chemistry'),
    (N'Pedagogy');
INSERT INTO dbo.Teachers ([Name], Salary, Surname) VALUES
    (N'Samantha', 2400, N'Adams'),
    (N'Jack', 2650, N'Underhill'),
    (N'David', 2200, N'Miller'),
    (N'Olivia', 2100, N'Taylor');
INSERT INTO dbo.Lectures (LectureRoom, SubjectId, TeacherId) VALUES
    (N'B103', 1, 1),
    (N'A204', 2, 2),
    (N'C302', 3, 3),
    (N'D115', 4, 4);
INSERT INTO dbo.GroupsLectures (GroupId, LectureId) VALUES
    (1, 1),
    (2, 2),
    (3, 3),
    (4, 4);
GO