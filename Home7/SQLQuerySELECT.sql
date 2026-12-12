USE OnlineStore;
GO

SELECT [Name], Price, StockQuantity
FROM Products
ORDER BY Name;

SELECT [Name], Price, StockQuantity
FROM Products
WHERE Price > 10000
ORDER BY Price ASC;

SELECT [Name], Price, StockQuantity
FROM Products
WHERE Price BETWEEN 1500 AND 22000
ORDER BY Price;

SELECT p.[Name], c.[Name] AS CategoryName, p.Price
FROM Products AS p
JOIN Categories AS c ON p.CategoryId = c.Id
WHERE c.[Name] IN (N'Laptops', N'Audio');

SELECT Id, FullName, Phone, Email
FROM Customers
WHERE FullName LIKE N'% K%';

INSERT INTO Customers (FullName, Phone, Email, RegisteredAt)
VALUES (N'Oleh Doroshenko', N'+380689990011', N'oleh.doroshenko@example.com', '2024-12-10');

UPDATE Customers
SET Phone = N'+380689990099',
    Email = N'oleh.d.new@example.com'
WHERE Email = N'oleh.doroshenko@example.com';

DELETE FROM Customers
WHERE Email = N'oleh.d.new@example.com'
  AND NOT EXISTS (
      SELECT 1
      FROM Orders AS o
      WHERE o.CustomerId = Customers.Id
  );

SELECT p.[Name] AS ProductName, c.[Name] AS CategoryName, p.Price
FROM Products AS p
JOIN Categories AS c ON p.CategoryId = c.Id
ORDER BY p.[Name];

SELECT c.FullName, c.Email, cp.BirthDate, cp.Address, cp.BonusBalance
FROM Customers AS c
LEFT JOIN CustomerProfiles AS cp ON c.Id = cp.CustomerId
ORDER BY c.Id;

SELECT
    o.Id AS OrderNumber,
    c.FullName AS CustomerName,
    m.FullName AS ManagerName,
    o.OrderDate,
    o.[Status],
    o.TotalAmount
FROM Orders AS o
JOIN Customers AS c ON o.CustomerId = c.Id
JOIN Managers AS m ON o.ManagerId = m.Id
ORDER BY o.Id;

SELECT
    p.[Name] AS ProductName,
    oi.Quantity,
    oi.UnitPrice,
    oi.Quantity * oi.UnitPrice AS LineTotal
FROM OrderItems AS oi
JOIN Products AS p ON oi.ProductId = p.Id
WHERE oi.OrderId = 6;

SELECT COUNT(*) AS TotalProductsCount
FROM Products;

SELECT
    MIN(Price) AS MinPrice,
    MAX(Price) AS MaxPrice,
    AVG(Price) AS AvgPrice
FROM Products;

SELECT SUM(TotalAmount) AS CompletedOrdersSum
FROM Orders
WHERE [Status] = N'Completed';

SELECT c.[Name] AS CategoryName, COUNT(p.Id) AS ProductsCount
FROM Categories AS c
LEFT JOIN Products AS p ON c.Id = p.CategoryId
GROUP BY c.[Name]
ORDER BY c.[Name];

SELECT c.[Name] AS CategoryName, AVG(p.Price) AS AvgPrice
FROM Categories AS c
LEFT JOIN Products AS p ON c.Id = p.CategoryId
GROUP BY c.[Name]
ORDER BY c.[Name];

SELECT c.FullName, COUNT(o.Id) AS OrdersCount
FROM Customers AS c
LEFT JOIN Orders AS o ON c.Id = o.CustomerId
GROUP BY c.Id, c.FullName
ORDER BY OrdersCount DESC, c.FullName;

SELECT c.FullName, COUNT(o.Id) AS OrdersCount
FROM Customers AS c
JOIN Orders AS o ON c.Id = o.CustomerId
GROUP BY c.Id, c.FullName
HAVING COUNT(o.Id) > 1;

SELECT [Name], Price
FROM Products
WHERE Price > (SELECT AVG(Price) FROM Products)
ORDER BY Price DESC;

SELECT Id, FullName, Email
FROM Customers
WHERE Id IN (
    SELECT DISTINCT o.CustomerId
    FROM Orders AS o
    JOIN OrderItems AS oi ON o.Id = oi.OrderId
    JOIN Products AS p ON oi.ProductId = p.Id
    JOIN Categories AS c ON p.CategoryId = c.Id
    WHERE c.[Name] = N'Laptops'
);

SELECT c.Id, c.FullName, c.Email
FROM Customers AS c
WHERE EXISTS (
    SELECT 1
    FROM Orders AS o
    WHERE o.CustomerId = c.Id
      AND o.[Status] = N'Completed'
);

SELECT p.Id, p.[Name], p.Price
FROM Products AS p
WHERE NOT EXISTS (
    SELECT 1
    FROM OrderItems AS oi
    WHERE oi.ProductId = p.Id
);

SELECT FullName, N'Customer' AS PersonType
FROM Customers
UNION
SELECT FullName, N'Manager' 
FROM Managers
ORDER BY FullName, PersonType;
GO

CREATE TRIGGER dbo.trg_Orders_MarkCompletedFlag
ON dbo.Orders
AFTER INSERT, UPDATE
AS
BEGIN
    UPDATE dbo.Orders
    SET CompletedDate = CAST(GETDATE() AS DATE)
    WHERE Id IN (
        SELECT Id
        FROM inserted
        WHERE [Status] = N'Completed'
    )
      AND CompletedDate IS NULL;
    IF EXISTS (SELECT 1 FROM inserted WHERE [Status] = N'Completed')
        PRINT N'Completed order date updated.';
END;
GO
UPDATE dbo.Orders
SET [Status] = N'Completed'
WHERE Id = 5;
SELECT Id, [Status], OrderDate, CompletedDate
FROM dbo.Orders
WHERE Id = 5;
GO
