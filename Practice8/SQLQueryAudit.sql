USE SportStore;
GO

INSERT INTO Trade.SaleItems (SaleId, ProductId, Quantity, UnitPrice)
VALUES (1, 2, 1, 3040.00);
GO
SELECT *
FROM Trade.SalesHistory;
GO

UPDATE Catalog.Products
SET StockQuantity = 0
WHERE Id = 1;
GO
SELECT *
FROM Catalog.ArchivedProducts;
GO

INSERT INTO CRM.Clients (FullName, Email, Phone, Gender, DiscountPercent, Newsletter)
VALUES (N'Iryna Savchuk', N'iryna.savchuk@example.com', N'+380671234567', N'Female', 5, N'Yes');
GO

DELETE FROM CRM.Clients
WHERE FullName = N'Nataliia Lysenko';
GO

INSERT INTO HR.Employees (FullName, PositionId, HireDate, Gender, Salary)
VALUES (N'Oleh Koval', 1, '2011-05-11', N'Male', 25000.00);
GO
DELETE FROM HR.Employees
WHERE FullName = N'Oleh Koval';
GO

INSERT INTO Trade.SaleItems (SaleId, ProductId, Quantity, UnitPrice)
VALUES (3, 1, 15, 3610.00);
GO
SELECT Id, FullName, DiscountPercent
FROM CRM.Clients
WHERE Id = 2;
GO

INSERT INTO Catalog.Manufacturers ([Name])
VALUES (N'Sport, Sun and Barbell');
GO
INSERT INTO Catalog.Products ([Name], CategoryId, ManufacturerId, StockQuantity, CostPrice, SalePrice)
VALUES (N'Power Barbell 20kg', 3, 5, 5, 3000.00, 5200.00);
GO

UPDATE Catalog.Products
SET StockQuantity = 1
WHERE Id = 3;
GO
SELECT *
FROM Catalog.LastUnitProducts;
GO

INSERT INTO Catalog.Products ([Name], CategoryId, ManufacturerId, StockQuantity, CostPrice, SalePrice)
VALUES (N'Fitness ball 6kg', 3, 1, 10, 900.00, 1450.00);
GO
INSERT INTO Catalog.Products ([Name], CategoryId, ManufacturerId, StockQuantity, CostPrice, SalePrice)
VALUES (N'Fitness ball 6kg', 3, 1, 5, 900.00, 1450.00);
GO
SELECT Id, [Name], CategoryId, ManufacturerId, StockQuantity, CostPrice, SalePrice
FROM Catalog.Products
WHERE [Name] = N'Fitness ball 6kg';
GO


INSERT INTO HR.Employees (FullName, PositionId, HireDate, Gender, Salary)
VALUES (N'Olena Koval', 1, '2020-05-10', N'Female', 21000.00);
GO
DELETE FROM HR.Employees
WHERE FullName = N'Olena Koval';
GO
SELECT *
FROM HR.Employees
WHERE FullName = N'Olena Koval';
SELECT *
FROM HR.ArchivedEmployees
WHERE FullName = N'Olena Koval';
GO

SELECT Id, [Name]
FROM HR.Positions;
SELECT COUNT(*) AS CurrentSalespersons
FROM HR.Employees e
JOIN HR.Positions p ON e.PositionId = p.Id
WHERE p.[Name] = N'Senior Salesperson';
GO
INSERT INTO HR.Employees (FullName, PositionId, HireDate, Gender, Salary)
VALUES (N'Test Salesperson', 2, '2024-02-01', N'Male', 19000.00);
GO
SELECT e.Id, e.FullName, p.[Name] AS PositionName
FROM HR.Employees e
JOIN HR.Positions p ON e.PositionId = p.Id
WHERE p.[Name] = N'Senior Salesperson';
GO