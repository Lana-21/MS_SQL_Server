USE SportStore;
GO

INSERT INTO Catalog.Categories ([Name])
VALUES
    (N'Footwear'),
    (N'Apparel'),
    (N'Equipment'),
    (N'Accessories');
INSERT INTO Catalog.Manufacturers ([Name])
VALUES
    (N'Nike'),
    (N'Adidas'),
    (N'Puma'),
    (N'Domyos');
INSERT INTO Catalog.Products ([Name], CategoryId, ManufacturerId, StockQuantity, CostPrice, SalePrice)
VALUES
    (N'Pegasus Running Shoes', 1, 1, 15, 2400.00, 3800.00),
    (N'Velocity Training Shoes', 1, 3, 12, 1950.00, 3200.00),
    (N'Dry Training T-Shirt', 2, 2, 30, 450.00, 890.00),
    (N'Fleece Sports Hoodie', 2, 1, 18, 950.00, 1750.00),
    (N'Pro Fitness Mat', 3, 4, 20, 320.00, 650.00),
    (N'Water Bottle 750 ml', 4, 2, 45, 140.00, 290.00);
INSERT INTO HR.Positions ([Name])
VALUES
    (N'Sales Consultant'),
    (N'Senior Salesperson'),
    (N'Floor Administrator');
INSERT INTO HR.Employees (FullName, PositionId, HireDate, Gender, Salary)
VALUES
    (N'Andrii Kovalenko', 1, '2024-03-15', N'Male', 22000.00),
    (N'Olena Melnyk', 2, '2023-07-01', N'Female', 26500.00),
    (N'Taras Bondar', 3, '2022-11-10', N'Male', 31000.00);
INSERT INTO CRM.Clients (FullName, Email, Phone, Gender, DiscountPercent, Newsletter)
VALUES
    (N'Iryna Savchuk', N'iryna.savchuk@example.com', N'+380671234567', N'Female', 5, N'Yes'),
    (N'Maksym Tkachenko', N'maks.tkachenko@example.com', N'+380509876543', N'Male', 10, N'No'),
    (N'Nataliia Lysenko', N'nataliia.lysenko@example.com', N'+380634567890', N'Female', 0, N'Yes');
INSERT INTO Trade.Sales (SaleDate, EmployeeId, ClientId)
VALUES
    ('2026-12-01 14:20:00', 1, 1),    
    ('2026-12-02 17:05:00', 2, NULL), 
    ('2026-12-04 12:40:00', 1, 2);    
INSERT INTO Trade.SaleItems (SaleId, ProductId, Quantity, UnitPrice)
VALUES
    (1, 1, 1, 3610.00), 
    (1, 6, 1, 275.50),  
    (2, 3, 2, 890.00), 
    (3, 4, 1, 1575.00), 
    (3, 5, 1, 585.00); 
GO