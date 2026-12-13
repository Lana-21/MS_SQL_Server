USE SportStore;
GO


DROP FUNCTION IF EXISTS dbo.GetUniqueClientsCount;
GO
CREATE FUNCTION dbo.GetUniqueClientsCount()
RETURNS INT
AS
BEGIN
    DECLARE @Count INT;
    SELECT @Count = COUNT(DISTINCT ClientId)
    FROM Trade.Sales
    WHERE ClientId IS NOT NULL;
    RETURN @Count;
END;
GO
SELECT dbo.GetUniqueClientsCount() AS UniqueClientsCount;
GO


DROP FUNCTION IF EXISTS dbo.GetAvgPriceByCategory;
GO
CREATE FUNCTION dbo.GetAvgPriceByCategory
(
    @CategoryName NVARCHAR(100)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @AvgPrice DECIMAL(10,2);
    SELECT @AvgPrice = AVG(CAST(p.SalePrice AS DECIMAL(10,2)))
    FROM Catalog.Products AS p
    JOIN Catalog.Categories AS cat ON p.CategoryId = cat.Id
    WHERE cat.[Name] = @CategoryName;
    RETURN @AvgPrice;
END;
GO
SELECT dbo.GetAvgPriceByCategory(N'Footwear') AS AvgPrice;
GO


DROP FUNCTION IF EXISTS dbo.GetAvgSaleAmountByDate;
GO
CREATE FUNCTION dbo.GetAvgSaleAmountByDate()
RETURNS TABLE
AS
RETURN
(
    SELECT
        CAST(s.SaleDate AS DATE) AS SaleDay,
        AVG(si.Quantity * si.UnitPrice) AS AvgSaleAmount
    FROM Trade.Sales AS s
    JOIN Trade.SaleItems AS si ON s.Id = si.SaleId
    GROUP BY CAST(s.SaleDate AS DATE)
);
GO
SELECT *
FROM dbo.GetAvgSaleAmountByDate()
ORDER BY SaleDay;
GO



DROP FUNCTION IF EXISTS dbo.GetLastSoldProduct;
GO
CREATE FUNCTION dbo.GetLastSoldProduct()
RETURNS TABLE
AS
RETURN
(
    SELECT TOP (1)
        p.Id,
        p.[Name] AS ProductName,
        cat.[Name] AS CategoryName,
        m.[Name] AS ManufacturerName,
        p.StockQuantity,
        p.CostPrice,
        p.SalePrice,
        si.Quantity AS SoldQuantity,
        si.UnitPrice AS SoldUnitPrice,
        s.SaleDate
    FROM Trade.SaleItems AS si
    JOIN Trade.Sales AS s ON si.SaleId = s.Id
    JOIN Catalog.Products AS p ON si.ProductId = p.Id
    JOIN Catalog.Categories AS cat ON p.CategoryId = cat.Id
    JOIN Catalog.Manufacturers AS m ON p.ManufacturerId = m.Id
    ORDER BY s.SaleDate DESC, si.Id DESC
);
GO
SELECT *
FROM dbo.GetLastSoldProduct();
GO



DROP FUNCTION IF EXISTS dbo.GetFirstSoldProduct;
GO
CREATE FUNCTION dbo.GetFirstSoldProduct()
RETURNS TABLE
AS
RETURN
(
    SELECT TOP (1)
        p.Id,
        p.[Name] AS ProductName,
        cat.[Name] AS CategoryName,
        m.[Name] AS ManufacturerName,
        p.StockQuantity,
        p.CostPrice,
        p.SalePrice,
        si.Quantity AS SoldQuantity,
        si.UnitPrice AS SoldUnitPrice,
        s.SaleDate
    FROM Trade.SaleItems AS si
    JOIN Trade.Sales AS s ON si.SaleId = s.Id
    JOIN Catalog.Products AS p ON si.ProductId = p.Id
    JOIN Catalog.Categories AS cat ON p.CategoryId = cat.Id
    JOIN Catalog.Manufacturers AS m ON p.ManufacturerId = m.Id
    ORDER BY s.SaleDate, si.Id
);
GO
SELECT *
FROM dbo.GetFirstSoldProduct();
GO


DROP FUNCTION IF EXISTS dbo.GetProductsByCategoryAndManufacturer;
GO
CREATE FUNCTION dbo.GetProductsByCategoryAndManufacturer
(
    @CategoryName NVARCHAR(100),
    @ManufacturerName NVARCHAR(100)
)
RETURNS TABLE
AS
RETURN
(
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
      AND m.[Name] = @ManufacturerName
);
GO
SELECT *
FROM dbo.GetProductsByCategoryAndManufacturer(N'Footwear', N'Nike')
ORDER BY ProductName;
GO