CREATE DATABASE Hospital2;
GO
USE Hospital2;
GO

CREATE TABLE dbo.Departments
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Departments PRIMARY KEY (Id),
    Building INT NOT NULL
        CONSTRAINT CK_Departments_Building CHECK (Building BETWEEN 1 AND 5),
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Departments_Name UNIQUE ([Name]),
        CONSTRAINT CK_Departments_Name CHECK (LEN([Name]) > 0)
);
CREATE TABLE dbo.Wards
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Wards PRIMARY KEY (Id),
    [Name] NVARCHAR(20) NOT NULL
        CONSTRAINT UQ_Wards_Name UNIQUE ([Name]),
        CONSTRAINT CK_Wards_Name CHECK (LEN([Name]) > 0),
    Places INT NOT NULL
        CONSTRAINT CK_Wards_Places CHECK (Places >= 1),
    DepartmentId INT NOT NULL
        CONSTRAINT FK_Wards_Departments FOREIGN KEY (DepartmentId)
        REFERENCES dbo.Departments (Id)
);
CREATE TABLE dbo.Doctors
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Doctors PRIMARY KEY (Id),
    [Name] NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Doctors_Name CHECK (LEN([Name]) > 0),
    Premium MONEY NOT NULL
        CONSTRAINT DF_Doctors_Premium DEFAULT 0
        CONSTRAINT CK_Doctors_Premium CHECK (Premium >= 0),
    Salary MONEY NOT NULL
        CONSTRAINT CK_Doctors_Salary CHECK (Salary > 0),
    Surname NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Doctors_Surname CHECK (LEN(Surname) > 0)
);
CREATE TABLE dbo.Examinations
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Examinations PRIMARY KEY (Id),
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Examinations_Name UNIQUE ([Name]),
        CONSTRAINT CK_Examinations_Name CHECK (LEN([Name]) > 0)
);
CREATE TABLE dbo.DoctorsExaminations
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_DoctorsExaminations PRIMARY KEY (Id),
    EndTime TIME NOT NULL,
    StartTime TIME NOT NULL
        CONSTRAINT CK_DoctorsExaminations_StartTime
        CHECK (StartTime >= '08:00:00' AND StartTime <= '18:00:00'),
    DoctorId INT NOT NULL
        CONSTRAINT FK_DoctorsExaminations_Doctors FOREIGN KEY (DoctorId)
        REFERENCES dbo.Doctors (Id),
    ExaminationId INT NOT NULL
        CONSTRAINT FK_DoctorsExaminations_Examinations FOREIGN KEY (ExaminationId)
        REFERENCES dbo.Examinations (Id),
    WardId INT NOT NULL
        CONSTRAINT FK_DoctorsExaminations_Wards FOREIGN KEY (WardId)
        REFERENCES dbo.Wards (Id),
    CONSTRAINT CK_DoctorsExaminations_EndTime CHECK (EndTime > StartTime)
);