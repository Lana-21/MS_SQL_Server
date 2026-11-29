CREATE DATABASE Hospital;
GO
USE Hospital;
GO

CREATE TABLE dbo.Departments
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Departments PRIMARY KEY (Id),
    [Name] NVARCHAR(100) NOT NULL 
        CONSTRAINT UQ_Departments_Name UNIQUE ([Name]),
        CONSTRAINT CK_Departments_Name CHECK (LEN([Name]) > 0)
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
CREATE TABLE dbo.Specializations
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Specializations PRIMARY KEY (Id),
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Specializations_Name UNIQUE ([Name]),
        CONSTRAINT CK_Specializations_Name CHECK (LEN([Name]) > 0)
);
CREATE TABLE dbo.DoctorsSpecializations
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_DoctorsSpecializations PRIMARY KEY (Id),
    DoctorId INT NOT NULL
        CONSTRAINT FK_DoctorsSpecializations_Doctors FOREIGN KEY (DoctorId)
        REFERENCES dbo.Doctors (Id),
    SpecializationId INT NOT NULL
        CONSTRAINT FK_DoctorsSpecializations_Specializations FOREIGN KEY (SpecializationId)
        REFERENCES dbo.Specializations (Id)
);
CREATE TABLE dbo.Sponsors
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Sponsors PRIMARY KEY (Id),
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Sponsors_Name UNIQUE ([Name]),
        CONSTRAINT CK_Sponsors_Name CHECK (LEN([Name]) > 0)
);
CREATE TABLE dbo.Donations
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Donations PRIMARY KEY (Id),
    Amount MONEY NOT NULL
        CONSTRAINT CK_Donations_Amount CHECK (Amount > 0),
    [Date] DATE NOT NULL
        CONSTRAINT DF_Donations_Date DEFAULT (GETDATE())
        CONSTRAINT CK_Donations_Date CHECK ([Date] <= GETDATE()),
    DepartmentId INT NOT NULL
        CONSTRAINT FK_Donations_Departments FOREIGN KEY (DepartmentId)
        REFERENCES dbo.Departments (Id),
    SponsorId INT NOT NULL
        CONSTRAINT FK_Donations_Sponsors FOREIGN KEY (SponsorId)
        REFERENCES dbo.Sponsors (Id)
);
CREATE TABLE dbo.Vacations
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Vacations PRIMARY KEY (Id),
    EndDate DATE NOT NULL,
    StartDate DATE NOT NULL, 
    DoctorId INT NOT NULL
        CONSTRAINT FK_Vacations_Doctors FOREIGN KEY (DoctorId)
        REFERENCES dbo.Doctors (Id),
        CONSTRAINT CK_Vacations_Dates CHECK (EndDate > StartDate),
);
CREATE TABLE dbo.Wards
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Wards PRIMARY KEY (Id),
    [Name] NVARCHAR(20) NOT NULL
        CONSTRAINT UQ_Wards_Name UNIQUE ([Name]),
        CONSTRAINT CK_Wards_Name CHECK (LEN([Name]) > 0),
    DepartmentId INT NOT NULL
        CONSTRAINT FK_Wards_Departments FOREIGN KEY (DepartmentId)
        REFERENCES dbo.Departments (Id)
);
