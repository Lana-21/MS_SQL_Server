CREATE DATABASE Academy;
GO
USE Academy;
GO

CREATE TABLE Groups (
    Id INT IDENTITY(1,1) 
        CONSTRAINT PK_Groups PRIMARY KEY,
    [Name] NVARCHAR(10) NOT NULL
        CONSTRAINT UQ_Groups_Name UNIQUE
        CONSTRAINT CK_Groups_Name CHECK (LEN([Name]) > 0),
    [Rating] INT NOT NULL
        CONSTRAINT CK_Groups_Rating CHECK (Rating BETWEEN 0 AND 5),
    [Year] INT NOT NULL
        CONSTRAINT CK_Groups_Year CHECK ([Year] BETWEEN 1 AND 5)
    );

CREATE TABLE Faculties (
    Id INT IDENTITY(1,1) 
        CONSTRAINT PK_Faculties PRIMARY KEY,
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Faculties_Name UNIQUE
        CONSTRAINT CK_Faculties_Name CHECK (LEN([Name]) > 0),
    [Dean] NVARCHAR(MAX) NOT NULL
        CONSTRAINT CK_Faculties_Dean CHECK (LEN([Dean]) > 0)
    );

CREATE TABLE Departments (
    Id INT IDENTITY(1,1) 
        CONSTRAINT PK_Departments PRIMARY KEY,
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Departments_Name UNIQUE
        CONSTRAINT CK_Departments_Name CHECK (LEN([Name]) > 0),
    [Financing] MONEY NOT NULL
        CONSTRAINT DF_Departments_Financing DEFAULT 0
        CONSTRAINT CK_Departments_Financing CHECK (Financing >= 0)
    );
