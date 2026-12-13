CREATE DATABASE SportStore;
GO
USE SportStore;
GO

CREATE SCHEMA Catalog;
GO
CREATE SCHEMA Trade;
GO
CREATE SCHEMA HR;
GO
CREATE SCHEMA CRM;
GO

CREATE TABLE Catalog.Categories
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Categories PRIMARY KEY (Id),
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Categories_Name UNIQUE ([Name]),
        CONSTRAINT CK_Categories_Name CHECK (LEN([Name]) > 0)
);
CREATE TABLE Catalog.Manufacturers
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Manufacturers PRIMARY KEY (Id),
    [Name] NVARCHAR(120) NOT NULL
        CONSTRAINT UQ_Manufacturers_Name UNIQUE ([Name]),
        CONSTRAINT CK_Manufacturers_Name CHECK (LEN([Name]) > 0)
);
CREATE TABLE Catalog.Products
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Products PRIMARY KEY (Id),
    [Name] NVARCHAR(150) NOT NULL
        CONSTRAINT CK_Products_Name CHECK (LEN([Name]) > 0),
    CategoryId INT NOT NULL
        CONSTRAINT FK_Products_Categories FOREIGN KEY (CategoryId)
        REFERENCES Catalog.Categories (Id),
    ManufacturerId INT NOT NULL
        CONSTRAINT FK_Products_Manufacturers FOREIGN KEY (ManufacturerId)
        REFERENCES Catalog.Manufacturers (Id),
    StockQuantity INT NOT NULL
        CONSTRAINT DF_Products_StockQuantity DEFAULT 0
        CONSTRAINT CK_Products_StockQuantity CHECK (StockQuantity >= 0),
    CostPrice MONEY NOT NULL
        CONSTRAINT CK_Products_CostPrice CHECK (CostPrice >= 0),
    SalePrice MONEY NOT NULL
        CONSTRAINT CK_Products_SalePrice CHECK (SalePrice >= 0)
);
CREATE TABLE Catalog.ArchivedProducts
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_ArchivedProducts PRIMARY KEY (Id),
    ProductId INT NOT NULL,
    [Name] NVARCHAR(150) NOT NULL,
    CategoryId INT NOT NULL,
    ManufacturerId INT NOT NULL,
    CostPrice MONEY NOT NULL,
    SalePrice MONEY NOT NULL,
    ArchivedDate DATETIME NOT NULL
        CONSTRAINT DF_ArchivedProducts_ArchivedDate DEFAULT (GETDATE())
);
CREATE TABLE Catalog.LastUnitProducts
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_LastUnitProducts PRIMARY KEY (Id),
    ProductId INT NOT NULL,
    [Name] NVARCHAR(150) NOT NULL,
    RemainingQuantity INT NOT NULL,
    NotifiedDate DATETIME NOT NULL
        CONSTRAINT DF_LastUnitProducts_NotifiedDate DEFAULT (GETDATE())
);
CREATE TABLE HR.Positions
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Positions PRIMARY KEY (Id),
    [Name] NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Positions_Name UNIQUE ([Name]),
        CONSTRAINT CK_Positions_Name CHECK (LEN([Name]) > 0)
);
CREATE TABLE HR.Employees
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Employees PRIMARY KEY (Id),
    FullName NVARCHAR(150) NOT NULL
        CONSTRAINT CK_Employees_FullName CHECK (LEN(FullName) > 0),
    PositionId INT NOT NULL
        CONSTRAINT FK_Employees_Positions FOREIGN KEY (PositionId)
        REFERENCES HR.Positions (Id),
    HireDate DATE NOT NULL,
    Gender NVARCHAR(10) NOT NULL
        CONSTRAINT CK_Employees_Gender CHECK (Gender IN (N'Male', N'Female')),
    Salary MONEY NOT NULL
        CONSTRAINT CK_Employees_Salary CHECK (Salary >= 0)
);
CREATE TABLE HR.ArchivedEmployees
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeId INT NOT NULL,
    FullName NVARCHAR(150) NOT NULL,
    PositionId INT NOT NULL,
    HireDate DATETIME NOT NULL,
    Gender NVARCHAR(20) NULL,
    Salary MONEY NOT NULL,
    DismissedDate DATETIME NOT NULL DEFAULT GETDATE()
);
GO
CREATE TABLE CRM.Clients
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Clients PRIMARY KEY (Id),
    FullName NVARCHAR(150) NOT NULL
        CONSTRAINT CK_Clients_FullName CHECK (LEN(FullName) > 0),
    Email NVARCHAR(150) NULL
        CONSTRAINT CK_Clients_Email CHECK (Email IS NULL OR LEN(Email) > 0),
    Phone NVARCHAR(30) NULL
        CONSTRAINT CK_Clients_Phone CHECK (Phone IS NULL OR LEN(Phone) > 0),
    Gender NVARCHAR(10) NULL
        CONSTRAINT CK_Clients_Gender CHECK (Gender IS NULL OR Gender IN (N'Male', N'Female')),
    DiscountPercent INT NOT NULL
        CONSTRAINT DF_Clients_DiscountPercent DEFAULT 0
        CONSTRAINT CK_Clients_DiscountPercent CHECK (DiscountPercent BETWEEN 0 AND 100),
    Newsletter NVARCHAR(10) NOT NULL
        CONSTRAINT DF_Clients_Newsletter DEFAULT (N'No')
        CONSTRAINT CK_Clients_Newsletter CHECK (Newsletter IN (N'Yes', N'No'))
);
CREATE TABLE Trade.Sales
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_Sales PRIMARY KEY (Id),
    SaleDate DATETIME NOT NULL
        CONSTRAINT DF_Sales_SaleDate DEFAULT (GETDATE()),
    EmployeeId INT NOT NULL
        CONSTRAINT FK_Sales_Employees FOREIGN KEY (EmployeeId)
        REFERENCES HR.Employees (Id),
    ClientId INT NULL
        CONSTRAINT FK_Sales_Clients FOREIGN KEY (ClientId)
        REFERENCES CRM.Clients (Id)
);
CREATE TABLE Trade.SaleItems
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_SaleItems PRIMARY KEY (Id),
    SaleId INT NOT NULL
        CONSTRAINT FK_SaleItems_Sales FOREIGN KEY (SaleId)
        REFERENCES Trade.Sales (Id),
    ProductId INT NOT NULL
        CONSTRAINT FK_SaleItems_Products FOREIGN KEY (ProductId)
        REFERENCES Catalog.Products (Id),
    Quantity INT NOT NULL
        CONSTRAINT CK_SaleItems_Quantity CHECK (Quantity > 0),
    UnitPrice MONEY NOT NULL
        CONSTRAINT CK_SaleItems_UnitPrice CHECK (UnitPrice >= 0)
);
CREATE TABLE Trade.SalesHistory
(
    Id INT IDENTITY(1, 1) NOT NULL
        CONSTRAINT PK_SalesHistory PRIMARY KEY (Id),
    SaleId INT NOT NULL,
    SaleDate DATETIME NOT NULL,
    EmployeeId INT NOT NULL,
    ClientId INT NULL,
    ProductId INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice MONEY NOT NULL
);
GO