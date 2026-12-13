USE SportStore;
GO

DROP PROCEDURE IF EXISTS dbo.ShowAllProducts;
GO
CREATE PROCEDURE dbo.ShowAllProducts
AS
BEGIN
    SELECT
        p.Id,
        p.[Name] AS ProductName,
        cat.[Name] AS CategoryName,
        m.[Name] AS ManufacturerName,
        p.StockQuantity,
        p.CostPrice,
        p.SalePrice
    FROM Catalog.Products AS p
    JOIN Catalog.Categories AS cat ON p.CategoryId = cat.Id
    JOIN Catalog.Manufacturers AS m ON p.ManufacturerId = m.Id
    ORDER BY p.Id;
END;
GO
EXEC dbo.ShowAllProducts;
GO


DROP PROCEDURE IF EXISTS dbo.ShowProductsByCategory;
GO
CREATE PROCEDURE dbo.ShowProductsByCategory
    @CategoryName NVARCHAR(100)
AS
BEGIN
    SELECT
        p.Id,
        p.[Name] AS ProductName,
        cat.[Name] AS CategoryName,
        m.[Name] AS ManufacturerName,
        p.StockQuantity,
        p.CostPrice,
        p.SalePrice
    FROM Catalog.Products AS p
    JOIN Catalog.Categories AS cat ON p.CategoryId = cat.Id
    JOIN Catalog.Manufacturers AS m ON p.ManufacturerId = m.Id
    WHERE cat.[Name] = @CategoryName
      AND p.StockQuantity > 0
    ORDER BY p.[Name];
END;
GO
EXEC dbo.ShowProductsByCategory @CategoryName = N'Footwear';
GO


DROP PROCEDURE IF EXISTS dbo.ShowTop3OldestClients;
GO
CREATE PROCEDURE dbo.ShowTop3OldestClients
AS
BEGIN
    SELECT TOP (3)
        c.Id,
        c.FullName,
        c.Email,
        c.Phone,
        c.Gender,
        c.DiscountPercent,
        c.Newsletter
    FROM CRM.Clients AS c
    ORDER BY c.Id;
END;
GO
EXEC dbo.ShowTop3OldestClients;
GO



DROP PROCEDURE IF EXISTS dbo.ShowBestEmployee;
GO
CREATE PROCEDURE dbo.ShowBestEmployee
AS
BEGIN
    SELECT TOP (1)
        e.Id,
        e.FullName,
        pos.[Name] AS PositionName,
        SUM(si.Quantity * si.UnitPrice) AS TotalSalesAmount
    FROM HR.Employees AS e
    JOIN HR.Positions AS pos ON e.PositionId = pos.Id
    LEFT JOIN Trade.Sales AS s ON e.Id = s.EmployeeId
    LEFT JOIN Trade.SaleItems AS si ON s.Id = si.SaleId
    GROUP BY
        e.Id,
        e.FullName,
        pos.[Name]
    ORDER BY TotalSalesAmount DESC;
END;
GO
EXEC dbo.ShowBestEmployee;
GO



DROP PROCEDURE IF EXISTS dbo.HasManufacturerProductsInStock;
GO
CREATE OR ALTER PROCEDURE dbo.HasManufacturerProductsInStock
    @ManufacturerName NVARCHAR(100)
AS
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Catalog.Products AS p
        JOIN Catalog.Manufacturers AS m ON p.ManufacturerId = m.Id
        WHERE m.[Name] = @ManufacturerName
          AND p.StockQuantity > 0
    )
        SELECT N'no' AS HasInStock;
    ELSE
        SELECT N'yes' AS HasInStock;
END;
GO
EXEC dbo.HasManufacturerProductsInStock N'Nike';
GO



DROP PROCEDURE IF EXISTS dbo.ShowMostPopularManufacturer;
GO
CREATE OR ALTER PROCEDURE dbo.ShowMostPopularManufacturer
AS
BEGIN
    SELECT TOP (1)
        m.Id,
        m.[Name] AS ManufacturerName,
        SUM(si.Quantity * si.UnitPrice) AS TotalSalesAmount
    FROM Catalog.Manufacturers AS m
    LEFT JOIN Catalog.Products AS p ON m.Id = p.ManufacturerId
    LEFT JOIN Trade.SaleItems AS si ON p.Id = si.ProductId
    GROUP BY
        m.Id,
        m.[Name]
    ORDER BY TotalSalesAmount DESC;
END;
GO
EXEC dbo.ShowMostPopularManufacturer;
GO

