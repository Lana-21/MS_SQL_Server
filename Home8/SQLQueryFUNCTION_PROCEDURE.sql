USE OnlineStore;
GO

-- 1
DECLARE @MinPrice DECIMAL(10,2);
SET @MinPrice = 1000;
SELECT [Name], Price
FROM Products
WHERE Price >= @MinPrice
ORDER BY Price;
-- 2
DECLARE @MinPrice2 DECIMAL(10,2);
DECLARE @MaxPrice2 DECIMAL(10,2);
SET @MinPrice2 = 500;
SET @MaxPrice2 = 2000;
SELECT [Name], Price
FROM Products
WHERE Price BETWEEN @MinPrice2 AND @MaxPrice2
ORDER BY Price;
-- 3
DECLARE @ProductsCount INT;
SELECT @ProductsCount = COUNT(*)
FROM Products;
SELECT @ProductsCount AS ProductsCount;
-- 4
DECLARE @CustomersCount INT;
SELECT @CustomersCount = COUNT(*)
FROM Customers;
PRINT N'Customers count: ' + CAST(@CustomersCount AS NVARCHAR(10));
-- 5
DECLARE @AvailableCount INT;
SELECT @AvailableCount = COUNT(*)
FROM Products
WHERE StockQuantity > 0;
IF @AvailableCount > 0
    PRINT N'Products are in stock';
ELSE
    PRINT N'No products in stock';
-- 6
DECLARE @Quantity INT;
SET @Quantity = 0;
IF @Quantity <= 0
    RAISERROR(N'Quantity must be greater than zero', 16, 1);
-- 7
DECLARE @CustomerId INT;
SET @CustomerId = 0;
IF @CustomerId <= 0
    THROW 50001, N'CustomerId must be greater than zero', 1;
-- 8
DROP TABLE IF EXISTS #ExpensiveProducts;
CREATE TABLE #ExpensiveProducts
(
    Id INT,
    [Name] NVARCHAR(100),
    Price DECIMAL(10,2)
);
INSERT INTO #ExpensiveProducts
SELECT Id, [Name], Price
FROM Products
WHERE Price > 2000;
SELECT *
FROM #ExpensiveProducts
ORDER BY Price;
DROP TABLE #ExpensiveProducts;
-- 9
DECLARE @CategoryProducts TABLE
(
    [Name] NVARCHAR(150),
    Price DECIMAL(10,2),
    StockQuantity INT
);
INSERT INTO @CategoryProducts
SELECT p.[Name], p.Price, p.StockQuantity
FROM Products AS p
JOIN Categories AS c ON p.CategoryId = c.Id
WHERE c.[Name] = N'Electronics';
SELECT *
FROM @CategoryProducts;
GO
-- 10
DROP FUNCTION IF EXISTS dbo.GetDiscountedPrice;
GO
CREATE FUNCTION dbo.GetDiscountedPrice
(
    @Price DECIMAL(10,2),
    @DiscountPercent DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @Price - (@Price * @DiscountPercent / 100);
END;
GO
SELECT dbo.GetDiscountedPrice(1000, 10) AS DiscountedPrice;
GO
-- 11
DROP FUNCTION IF EXISTS dbo.GetCustomerOrdersCount;
GO
CREATE FUNCTION dbo.GetCustomerOrdersCount
(
    @CustomerId INT
)
RETURNS INT
AS
BEGIN
    DECLARE @Count INT;
    SELECT @Count = COUNT(*)
    FROM Orders
    WHERE CustomerId = @CustomerId;
    RETURN @Count;
END;
GO
SELECT
    Id,
    FullName,
    dbo.GetCustomerOrdersCount(Id) AS OrdersCount
FROM Customers
ORDER BY FullName;
GO
-- 12
DROP FUNCTION IF EXISTS dbo.GetProductOrdersCount;
GO
CREATE FUNCTION dbo.GetProductOrdersCount
(
    @ProductId INT
)
RETURNS INT
AS
BEGIN
    DECLARE @Count INT;
    SELECT @Count = COUNT(*)
    FROM OrderItems
    WHERE ProductId = @ProductId;
    RETURN @Count;
END;
GO
SELECT
    Id,
    [Name],
    dbo.GetProductOrdersCount(Id) AS OrdersCount
FROM Products
ORDER BY [Name];
GO
-- 13
DROP FUNCTION IF EXISTS dbo.GetProductsByCategory;
GO
CREATE FUNCTION dbo.GetProductsByCategory
(
    @CategoryId INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT [Name], Price, StockQuantity
    FROM Products
    WHERE CategoryId = @CategoryId
);
GO
SELECT *
FROM dbo.GetProductsByCategory(1)
ORDER BY [Name];
GO
-- 14
DROP FUNCTION IF EXISTS dbo.GetProductsByMaxPrice;
GO
CREATE FUNCTION dbo.GetProductsByMaxPrice
(
    @MaxPrice DECIMAL(10,2)
)
RETURNS TABLE
AS
RETURN
(
    SELECT [Name], Price, StockQuantity
    FROM Products
    WHERE Price <= @MaxPrice
);
GO
SELECT *
FROM dbo.GetProductsByMaxPrice(1500)
ORDER BY Price;
GO
-- 15
DROP PROCEDURE IF EXISTS dbo.ShowAvailableProducts;
GO
CREATE PROCEDURE dbo.ShowAvailableProducts
AS
BEGIN
    SELECT [Name], Price, StockQuantity
    FROM Products
    WHERE StockQuantity > 0
    ORDER BY [Name];
END;
GO
EXEC dbo.ShowAvailableProducts;
GO
-- 16
DROP PROCEDURE IF EXISTS dbo.ShowProductsByCategory;
GO
CREATE PROCEDURE dbo.ShowProductsByCategory
    @CategoryId INT
AS
BEGIN
    SELECT [Name], Price, StockQuantity
    FROM Products
    WHERE CategoryId = @CategoryId
    ORDER BY [Name];
END;
GO
EXEC dbo.ShowProductsByCategory @CategoryId = 1;
GO
-- 17
DROP PROCEDURE IF EXISTS dbo.ShowProductsByPriceRange;
GO
CREATE PROCEDURE dbo.ShowProductsByPriceRange
    @MinPrice DECIMAL(10,2),
    @MaxPrice DECIMAL(10,2)
AS
BEGIN
    IF @MinPrice < 0 OR @MaxPrice < 0
        THROW 50002, N'Price cannot be negative', 1;
    IF @MinPrice > @MaxPrice
        THROW 50002, N'MinPrice cannot be greater than MaxPrice', 1;
    SELECT [Name], Price, StockQuantity
    FROM Products
    WHERE Price BETWEEN @MinPrice AND @MaxPrice
    ORDER BY Price;
END;
GO
EXEC dbo.ShowProductsByPriceRange @MinPrice = 500, @MaxPrice = 2000;
GO
-- 18
DROP PROCEDURE IF EXISTS dbo.AddCustomer;
GO
CREATE PROCEDURE dbo.AddCustomer
    @FullName NVARCHAR(100),
    @Phone NVARCHAR(100),
    @Email NVARCHAR(100)
AS
BEGIN
    INSERT INTO Customers (FullName, Phone, Email)
    VALUES (@FullName, @Phone, @Email);
END;
GO
EXEC dbo.AddCustomer
    @FullName = N'Alina Koval',
    @Phone = N'+380501111111',
    @Email = N'alina.koval@com.com';
GO
-- 19
DROP PROCEDURE IF EXISTS dbo.UpdateProductPrice;
GO
CREATE PROCEDURE dbo.UpdateProductPrice
    @ProductId INT,
    @NewPrice DECIMAL(10,2)
AS
BEGIN
    IF @NewPrice <= 0
        THROW 50003, N'Price must be greater than 0', 1;
    UPDATE Products
    SET Price = @NewPrice
    WHERE Id = @ProductId;
END;
GO
EXEC dbo.UpdateProductPrice @ProductId = 1, @NewPrice = 1000;
GO
-- 20
DROP PROCEDURE IF EXISTS dbo.GetAvailableProductsCount;
GO
CREATE PROCEDURE dbo.GetAvailableProductsCount
    @Count INT OUTPUT
AS
BEGIN
    SELECT @Count = COUNT(*)
    FROM Products
    WHERE StockQuantity > 0;
END;
GO
DECLARE @Result INT;
EXEC dbo.GetAvailableProductsCount @Count = @Result OUTPUT;
PRINT N'Available products count: ' + CAST(@Result AS NVARCHAR(10));
GO
-- 21
DROP FUNCTION IF EXISTS dbo.GetCompletedOrdersSum;
GO
CREATE FUNCTION dbo.GetCompletedOrdersSum
(
    @CustomerId INT
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @Sum DECIMAL(10,2);
    SELECT @Sum = SUM(TotalAmount)
    FROM Orders
    WHERE CustomerId = @CustomerId
      AND [Status] = N'Completed';
    RETURN @Sum;
END;
GO
SELECT dbo.GetCompletedOrdersSum(2) AS CompletedOrdersSum;
GO
-- 22
DROP FUNCTION IF EXISTS dbo.GetOrderItems;
GO
CREATE FUNCTION dbo.GetOrderItems
(
    @OrderId INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        p.[Name] AS ProductName,
        oi.Quantity,
        oi.UnitPrice,
        oi.Quantity * oi.UnitPrice AS ItemTotal
    FROM OrderItems AS oi
    JOIN Products AS p ON oi.ProductId = p.Id
    WHERE oi.OrderId = @OrderId
);
GO
SELECT *
FROM dbo.GetOrderItems(2)
ORDER BY ProductName;
GO
-- 23
DROP PROCEDURE IF EXISTS dbo.AddOrder;
GO
CREATE PROCEDURE dbo.AddOrder
    @CustomerId INT,
    @ManagerId INT,
    @TotalAmount DECIMAL(10,2)
AS
BEGIN
    IF @TotalAmount <= 0
        THROW 50004, N'TotalAmount must be greater than zero', 1;
    IF NOT EXISTS (SELECT 1 FROM Customers WHERE Id = @CustomerId)
        THROW 50005, N'Customer does not exist', 1;
    INSERT INTO Orders (CustomerId, ManagerId, TotalAmount)
    VALUES (@CustomerId, @ManagerId, @TotalAmount);
END;
GO
EXEC dbo.AddOrder
    @CustomerId = 2,
    @ManagerId = 2,
    @TotalAmount = 5500.00;
GO
SELECT *
FROM Orders
GO
-- 24
DROP PROCEDURE IF EXISTS dbo.ShowCategoryStatistics;
GO
CREATE PROCEDURE dbo.ShowCategoryStatistics
AS
BEGIN
    CREATE TABLE #CategoryStats
    (
        CategoryName NVARCHAR(100),
        ProductsCount INT,
        AvgPrice DECIMAL(10,2),
        TotalStock INT
    );
    INSERT INTO #CategoryStats
    SELECT
        c.[Name],
        COUNT(p.Id),
        AVG(p.Price),
        SUM(p.StockQuantity)
    FROM Categories AS c
    LEFT JOIN Products AS p ON c.Id = p.CategoryId
    GROUP BY c.[Name];
    SELECT *
    FROM #CategoryStats
    ORDER BY CategoryName;
END;
GO
EXEC dbo.ShowCategoryStatistics;
GO
-- 25
DROP PROCEDURE IF EXISTS dbo.CancelOrder;
GO
CREATE PROCEDURE dbo.CancelOrder
    @OrderId INT
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Orders WHERE Id = @OrderId)
        THROW 50006, N'Order does not exist', 1;
    UPDATE Orders
    SET [Status] = N'Cancelled'
    WHERE Id = @OrderId;
END;
GO
EXEC dbo.CancelOrder @OrderId = 3;
GO
SELECT Id, CustomerId, ManagerId, OrderDate, [Status], TotalAmount
FROM Orders
WHERE Id = 3;
GO