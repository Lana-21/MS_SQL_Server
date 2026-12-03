USE Academy3;
GO

INSERT INTO dbo.Faculties ([Name]) VALUES
    (N'Computer Science'),
    (N'Engineering');
INSERT INTO dbo.Departments (Financing, [Name], FacultyId) VALUES
    (120000.00, N'Software Development', 1),
    (80000.00, N'Cybersecurity', 1),
    (95000.00, N'Automation', 2);
INSERT INTO dbo.Groups ([Name], [Year], DepartmentId) VALUES
    (N'CS-101', 1, 1),
    (N'CS-202', 2, 1),
    (N'SEC-101', 1, 2),
    (N'AUT-301', 3, 3);
INSERT INTO dbo.Subjects ([Name]) VALUES
    (N'Databases'),
    (N'C# Programming'),
    (N'Network Security'),
    (N'Robotics');
INSERT INTO dbo.Teachers ([Name], Salary, Surname) VALUES
    (N'Dave', 25000.00, N'McQueen'),
    (N'Jack', 27000.00, N'Underhill'),
    (N'Anna', 22000.00, N'Brown'),
    (N'Mark', 21000.00, N'Taylor');
INSERT INTO dbo.Lectures (DayOfWeek, LectureRoom, SubjectId, TeacherId) VALUES
    (1, N'D201', 1, 1),
    (3, N'D201', 2, 1),
    (3, N'A105', 3, 2),
    (4, N'D201', 1, 2),
    (4, N'B302', 4, 3),
    (2, N'C101', 2, 4);
INSERT INTO dbo.GroupsLectures (GroupId, LectureId) VALUES
    (1, 1),
    (2, 1),
    (1, 2),
    (3, 3),
    (2, 4),
    (4, 5),
    (1, 6);
