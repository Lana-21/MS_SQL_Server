CREATE DATABASE Academy4;
GO
USE Academy4;
GO

CREATE TABLE dbo.Teachers
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Teachers PRIMARY KEY (Id),
    [Name] NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Teachers_Name CHECK (LEN([Name]) > 0),
    Surname NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Teachers_Surname CHECK (LEN(Surname) > 0)
);
CREATE TABLE dbo.Assistants
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Assistants PRIMARY KEY (Id),
    TeacherId INT NOT NULL
        CONSTRAINT FK_Assistants_Teachers FOREIGN KEY (TeacherId)
        REFERENCES dbo.Teachers (Id)
);
CREATE TABLE dbo.Curators
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Curators PRIMARY KEY (Id),
    TeacherId INT NOT NULL
        CONSTRAINT FK_Curators_Teachers FOREIGN KEY (TeacherId)
        REFERENCES dbo.Teachers (Id)
);
CREATE TABLE dbo.Deans
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Deans PRIMARY KEY (Id),
    TeacherId INT NOT NULL
        CONSTRAINT FK_Deans_Teachers FOREIGN KEY (TeacherId)
        REFERENCES dbo.Teachers (Id)
);
CREATE TABLE dbo.Heads
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Heads PRIMARY KEY (Id),
    TeacherId INT NOT NULL
        CONSTRAINT FK_Heads_Teachers FOREIGN KEY (TeacherId)
        REFERENCES dbo.Teachers (Id)
);
CREATE TABLE dbo.Faculties
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Faculties PRIMARY KEY (Id),
    Building INT NOT NULL
        CONSTRAINT CK_Faculties_Building CHECK (Building BETWEEN 1 AND 5),
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Faculties_Name UNIQUE ([Name]),
        CONSTRAINT CK_Faculties_Name CHECK (LEN([Name]) > 0),
    DeanId INT NOT NULL
        CONSTRAINT FK_Faculties_Deans FOREIGN KEY (DeanId)
        REFERENCES dbo.Deans (Id)
);
CREATE TABLE dbo.Departments
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Departments PRIMARY KEY (Id),
    Building INT NOT NULL
        CONSTRAINT CK_Departments_Building CHECK (Building BETWEEN 1 AND 5),
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Departments_Name UNIQUE ([Name]),
        CONSTRAINT CK_Departments_Name CHECK (LEN([Name]) > 0),
    FacultyId INT NOT NULL
        CONSTRAINT FK_Departments_Faculties FOREIGN KEY (FacultyId)
        REFERENCES dbo.Faculties (Id),
    HeadId INT NOT NULL
        CONSTRAINT FK_Departments_Heads FOREIGN KEY (HeadId)
        REFERENCES dbo.Heads (Id)
);
CREATE TABLE dbo.Groups
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Groups PRIMARY KEY (Id),
    [Name] NVARCHAR(10) NOT NULL
        CONSTRAINT UQ_Groups_Name UNIQUE ([Name]),
        CONSTRAINT CK_Groups_Name CHECK (LEN([Name]) > 0),
    [Year] INT NOT NULL
        CONSTRAINT CK_Groups_Year CHECK ([Year] BETWEEN 1 AND 5),
    DepartmentId INT NOT NULL
        CONSTRAINT FK_Groups_Departments FOREIGN KEY (DepartmentId)
        REFERENCES dbo.Departments (Id)
);
CREATE TABLE dbo.GroupsCurators
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_GroupsCurators PRIMARY KEY (Id),
    CuratorId INT NOT NULL
        CONSTRAINT FK_GroupsCurators_Curators FOREIGN KEY (CuratorId)
        REFERENCES dbo.Curators (Id),
    GroupId INT NOT NULL
        CONSTRAINT FK_GroupsCurators_Groups FOREIGN KEY (GroupId)
        REFERENCES dbo.Groups (Id)
);
CREATE TABLE dbo.Subjects
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Subjects PRIMARY KEY (Id),
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Subjects_Name UNIQUE ([Name]),
        CONSTRAINT CK_Subjects_Name CHECK (LEN([Name]) > 0)
);
CREATE TABLE dbo.LectureRooms
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_LectureRooms PRIMARY KEY (Id),
    Building INT NOT NULL
        CONSTRAINT CK_LectureRooms_Building CHECK (Building BETWEEN 1 AND 5),
    [Name] NVARCHAR(10) NOT NULL
        CONSTRAINT UQ_LectureRooms_Name UNIQUE ([Name]),
        CONSTRAINT CK_LectureRooms_Name CHECK (LEN([Name]) > 0)
);
CREATE TABLE dbo.Lectures
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Lectures PRIMARY KEY (Id),
    SubjectId INT NOT NULL
        CONSTRAINT FK_Lectures_Subjects FOREIGN KEY (SubjectId)
        REFERENCES dbo.Subjects (Id),
    TeacherId INT NOT NULL
        CONSTRAINT FK_Lectures_Teachers FOREIGN KEY (TeacherId)
        REFERENCES dbo.Teachers (Id)
);
CREATE TABLE dbo.GroupsLectures
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_GroupsLectures PRIMARY KEY (Id),
    GroupId INT NOT NULL
        CONSTRAINT FK_GroupsLectures_Groups FOREIGN KEY (GroupId)
        REFERENCES dbo.Groups (Id),
    LectureId INT NOT NULL
        CONSTRAINT FK_GroupsLectures_Lectures FOREIGN KEY (LectureId)
        REFERENCES dbo.Lectures (Id)
);
CREATE TABLE dbo.Schedules
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Schedules PRIMARY KEY (Id),
    Class INT NOT NULL
        CONSTRAINT CK_Schedules_Class CHECK (Class BETWEEN 1 AND 8),
    DayOfWeek INT NOT NULL
        CONSTRAINT CK_Schedules_DayOfWeek CHECK (DayOfWeek BETWEEN 1 AND 7),
    [Week] INT NOT NULL
        CONSTRAINT CK_Schedules_Week CHECK ([Week] BETWEEN 1 AND 52),
    LectureId INT NOT NULL
        CONSTRAINT FK_Schedules_Lectures FOREIGN KEY (LectureId)
        REFERENCES dbo.Lectures (Id),
    LectureRoomId INT NOT NULL
        CONSTRAINT FK_Schedules_LectureRooms FOREIGN KEY (LectureRoomId)
        REFERENCES dbo.LectureRooms (Id)
);