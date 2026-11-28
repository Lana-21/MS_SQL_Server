USE Academy;
GO
INSERT INTO dbo.Groups ([Name], Rating, [Year]) VALUES
(N'КН-51', 3, 5),
(N'ПЗ-52', 4, 5),
(N'ІТ-53', 1, 5),
(N'КН-31', 5, 3),
(N'ПЗ-21', 2, 2);
INSERT INTO dbo.Faculties ([Name], Dean) VALUES
(N'Computer Science', N'Іван Коваленко'),
(N'Software Engineering', N'Олена Ткаченко'),
(N'Cybernetics', N'Петро Мельник'),
(N'Economics', N'Марія Шевченко');
INSERT INTO dbo.Departments ([Name], Financing) VALUES
(N'Software Development', 30000),
(N'Artificial Intelligence', 9500),
(N'Cybersecurity', 18000),
(N'Applied Mathematics', 8000),
(N'Database Systems', 27000);
INSERT INTO dbo.Teachers (EmploymentDate, IsAssistant, IsProfessor, [Name], [Position], Premium, Salary, Surname) VALUES
('1995-03-15', 0, 1, N'Олександр', N'Professor', 300, 1500, N'Бондар'),
('1998-09-01', 0, 1, N'Анна', N'Professor', 200, 950, N'Мороз'),
('2005-02-10', 1, 0, N'Дмитро', N'Assistant', 250, 800, N'Лисенко'),
('1999-11-20', 1, 0, N'Ірина', N'Assistant', 180, 500, N'Савченко'),
('2012-09-01', 1, 0, N'Олег', N'Assistant', 150, 1100, N'Кравчук'),
('1997-05-12', 0, 0, N'Софія', N'Docent', 400, 1200, N'Гнатюк');
