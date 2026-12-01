CREATE DATABASE Academy2;
GO
USE Academy2;
GO

CREATE TABLE dbo.Curators (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Curators PRIMARY KEY,
    [Name] NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Curators_Name CHECK (LEN([Name]) > 0),
    Surname NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Curators_Surname CHECK (LEN(Surname) > 0)
);
CREATE TABLE dbo.Faculties (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Faculties PRIMARY KEY,
    Financing MONEY NOT NULL
        CONSTRAINT DF_Faculties_Financing DEFAULT 0
        CONSTRAINT CK_Faculties_Financing CHECK (Financing >= 0),
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Faculties_Name UNIQUE
        CONSTRAINT CK_Faculties_Name CHECK (LEN([Name]) > 0)
);
CREATE TABLE dbo.Departments (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Departments PRIMARY KEY,
    Financing MONEY NOT NULL
        CONSTRAINT DF_Departments_Financing DEFAULT 0
        CONSTRAINT CK_Departments_Financing CHECK (Financing >= 0),
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Departments_Name UNIQUE
        CONSTRAINT CK_Departments_Name CHECK (LEN([Name]) > 0),
    FacultyId INT NOT NULL
        CONSTRAINT FK_Departments_Faculties FOREIGN KEY (FacultyId)
        REFERENCES dbo.Faculties (Id)
);
CREATE TABLE dbo.Groups (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Groups PRIMARY KEY,
    [Name] NVARCHAR(10) NOT NULL
        CONSTRAINT UQ_Groups_Name UNIQUE
        CONSTRAINT CK_Groups_Name CHECK (LEN([Name]) > 0),
    [Year] INT NOT NULL
        CONSTRAINT CK_Groups_Year CHECK ([Year] BETWEEN 1 AND 5),
    DepartmentId INT NOT NULL
        CONSTRAINT FK_Groups_Departments FOREIGN KEY (DepartmentId)
        REFERENCES dbo.Departments (Id)
);
CREATE TABLE dbo.GroupsCurators (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_GroupsCurators PRIMARY KEY,
    CuratorId INT NOT NULL
        CONSTRAINT FK_GroupsCurators_Curators FOREIGN KEY (CuratorId)
        REFERENCES dbo.Curators (Id),
    GroupId INT NOT NULL
        CONSTRAINT FK_GroupsCurators_Groups FOREIGN KEY (GroupId)
        REFERENCES dbo.Groups (Id)
);
CREATE TABLE dbo.Subjects (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Subjects PRIMARY KEY,
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Subjects_Name UNIQUE
        CONSTRAINT CK_Subjects_Name CHECK (LEN([Name]) > 0)
);
CREATE TABLE dbo.Teachers (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Teachers PRIMARY KEY,
    [Name] NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Teachers_Name CHECK (LEN([Name]) > 0),
    Salary MONEY NOT NULL
        CONSTRAINT CK_Teachers_Salary CHECK (Salary > 0),
    Surname NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Teachers_Surname CHECK (LEN(Surname) > 0)
);
CREATE TABLE dbo.Lectures (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Lectures PRIMARY KEY,
    LectureRoom NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Lectures_LectureRoom CHECK (LEN(LectureRoom) > 0),
    SubjectId INT NOT NULL
        CONSTRAINT FK_Lectures_Subjects FOREIGN KEY (SubjectId)
        REFERENCES dbo.Subjects (Id),
    TeacherId INT NOT NULL
        CONSTRAINT FK_Lectures_Teachers FOREIGN KEY (TeacherId)
        REFERENCES dbo.Teachers (Id)
);
CREATE TABLE dbo.GroupsLectures (
    Id INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_GroupsLectures PRIMARY KEY,
    GroupId INT NOT NULL
        CONSTRAINT FK_GroupsLectures_Groups FOREIGN KEY (GroupId)
        REFERENCES dbo.Groups (Id),
    LectureId INT NOT NULL
        CONSTRAINT FK_GroupsLectures_Lectures FOREIGN KEY (LectureId)
        REFERENCES dbo.Lectures (Id)
);
GO