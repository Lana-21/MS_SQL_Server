USE SportStore;
GO

CREATE TRIGGER trg_CopySaleToHistory
ON Trade.SaleItems
FOR INSERT
AS
BEGIN
    INSERT INTO Trade.SalesHistory (SaleId, SaleDate, EmployeeId, ClientId, ProductId, Quantity, UnitPrice)
    SELECT i.SaleId, s.SaleDate, s.EmployeeId, s.ClientId, i.ProductId, i.Quantity, i.UnitPrice
    FROM inserted i
    JOIN Trade.Sales s ON i.SaleId = s.Id;
END
GO

CREATE TRIGGER trg_MoveSoldOutProductToArchive
ON Catalog.Products
AFTER UPDATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE StockQuantity = 0)
    BEGIN
        INSERT INTO Catalog.ArchivedProducts (ProductId, [Name], CategoryId, ManufacturerId, CostPrice, SalePrice)
        SELECT i.Id, i.[Name], i.CategoryId, i.ManufacturerId, i.CostPrice, i.SalePrice
        FROM inserted i
        JOIN deleted d ON i.Id = d.Id
        WHERE i.StockQuantity = 0 AND d.StockQuantity > 0;
    END
END
GO

CREATE TRIGGER trg_PreventDuplicateClient
ON CRM.Clients
FOR INSERT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted i JOIN CRM.Clients c
            ON c.FullName = i.FullName
           AND c.Email = i.Email
           AND c.Id <> i.Id
    )
    BEGIN
        RAISERROR(N'A client with the same full name and email is already registered.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END
GO

CREATE TRIGGER trg_BlockClientDelete
ON CRM.Clients
FOR DELETE
AS
BEGIN
    RAISERROR(N'Deleting clients is prohibited.', 16, 1);
    ROLLBACK TRANSACTION;
END
GO

CREATE TRIGGER trg_BlockOldEmployeeDelete
ON HR.Employees
FOR DELETE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM deleted d WHERE YEAR(d.HireDate) < 2015)
    BEGIN
        RAISERROR(N'Cannot delete an employee hired before 2015.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END
GO

CREATE TRIGGER trg_UpdateClientDiscountByTotal
ON Trade.SaleItems
AFTER INSERT
AS
BEGIN
    UPDATE c
    SET c.DiscountPercent = 15
    FROM CRM.Clients c
    WHERE c.Id IN (
        SELECT s.ClientId
        FROM Trade.Sales s
        JOIN inserted i ON i.SaleId = s.Id
        WHERE s.ClientId IS NOT NULL
    )
    AND (
        SELECT SUM(si.Quantity * si.UnitPrice)
        FROM Trade.Sales s
        JOIN Trade.SaleItems si ON si.SaleId = s.Id
        WHERE s.ClientId = c.Id
    ) > 50000;
END
GO

CREATE TRIGGER trg_BlockSpecificManufacturerProduct
ON Catalog.Products
FOR INSERT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted i
        JOIN Catalog.Manufacturers m ON i.ManufacturerId = m.Id
        WHERE m.[Name] IN (N'Sport, Sun and Barbell')
    )
    BEGIN
        RAISERROR(N'Adding products from manufacturer "Sport, Sun and Barbell" is prohibited.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END
GO

CREATE TRIGGER trg_CheckLastUnitProduct
ON Catalog.Products
AFTER UPDATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE StockQuantity = 1)
    BEGIN
        INSERT INTO Catalog.LastUnitProducts (ProductId, [Name], RemainingQuantity)
        SELECT i.Id, i.[Name], i.StockQuantity
        FROM inserted i
        JOIN deleted d ON i.Id = d.Id
        WHERE i.StockQuantity = 1 AND d.StockQuantity <> 1;
    END
END
GO

CREATE TRIGGER trg_MergeOrInsertProduct
ON Catalog.Products
INSTEAD OF INSERT
AS
BEGIN
    DECLARE  @MyCount INT;
    SELECT @MyCount = COUNT(*)
    FROM Catalog.Products p
    JOIN inserted i
        ON p.[Name] = i.[Name]
       AND p.CategoryId = i.CategoryId
       AND p.ManufacturerId = i.ManufacturerId
       AND p.CostPrice = i.CostPrice
       AND p.SalePrice = i.SalePrice;
    IF @MyCount > 0
    BEGIN
        UPDATE p
        SET p.StockQuantity = p.StockQuantity + i.StockQuantity
        FROM Catalog.Products p
        JOIN inserted i
            ON p.[Name] = i.[Name]
           AND p.CategoryId = i.CategoryId
           AND p.ManufacturerId = i.ManufacturerId
           AND p.CostPrice = i.CostPrice
           AND p.SalePrice = i.SalePrice;
    END
    ELSE
    BEGIN
        INSERT INTO Catalog.Products ([Name], CategoryId, ManufacturerId, StockQuantity, CostPrice, SalePrice)
        SELECT [Name], CategoryId, ManufacturerId, StockQuantity, CostPrice, SalePrice
        FROM inserted;
    END
END
GO

CREATE TRIGGER trg_MoveDismissedEmployeeToArchive
ON HR.Employees
AFTER DELETE
AS
BEGIN
    INSERT INTO HR.ArchivedEmployees (EmployeeId, FullName, PositionId, HireDate, Gender, Salary)
    SELECT Id, FullName, PositionId, HireDate, Gender, Salary
    FROM deleted;
END
GO

CREATE TRIGGER trg_LimitSalespersonCount
ON HR.Employees
FOR INSERT
AS
BEGIN
    DECLARE @Salespersons INT;
    SELECT @Salespersons = COUNT(*)
    FROM HR.Employees e
    JOIN HR.Positions p ON e.PositionId = p.Id
    WHERE p.[Name] = N'Senior Salesperson';
    IF EXISTS (SELECT 1 FROM inserted i
        JOIN HR.Positions p ON i.PositionId = p.Id
        WHERE p.[Name] = N'Senior Salesperson'
    )
    AND @Salespersons > 6
    BEGIN
        RAISERROR(N'Too many salespersons', 16, 1);
        ROLLBACK TRANSACTION;
    END
END
GO



