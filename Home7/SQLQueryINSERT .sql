USE OnlineStore;
GO

INSERT INTO Categories ([Name]) VALUES
(N'Laptops'),
(N'Smartphones'),
(N'Accessories'),
(N'Audio');
INSERT INTO Products (CategoryId, [Name], Price, StockQuantity, IsActive) VALUES
(1, N'Lenovo IdeaPad Slim 3', 22500.00, 12, 1),
(1, N'ASUS VivoBook 15', 26800.00, 7, 1),
(1, N'HP Pavilion 14', 24900.00, 5, 1),
(2, N'Samsung Galaxy A35', 14500.00, 20, 1),
(2, N'Google Pixel 8a', 21000.00, 9, 1),
(2, N'Xiaomi Redmi Note 13', 9800.00, 25, 1),
(3, N'USB-C Hub 7-in-1', 1450.00, 40, 1),
(3, N'Logitech Wireless Mouse', 1150.00, 30, 1),
(3, N'Laptop Backpack 15.6"', 1890.00, 15, 1),
(4, N'Sony WH-CH720N Headphones', 4600.00, 14, 1),
(4, N'JBL Flip 6 Speaker', 5200.00, 8, 1),
(4, N'HyperX SoloCast Microphone', 2350.00, 6, 1); 
INSERT INTO Customers (FullName, Phone, Email, RegisteredAt) VALUES
(N'Ivan Kovalenko', N'+380501112233', N'ivan.kovalenko@example.com', '2026-01-15'),
(N'Olena Shevchenko', N'+380672223344', N'olena.shevchenko@example.com', '2026-02-10'),
(N'Andrii Bondar', N'+380633334455', N'andrii.bondar@example.com', '2026-03-05'),
(N'Mariia Tkachenko', N'+380934445566', N'mariia.tkachenko@example.com', '2026-04-12'),
(N'Dmytro Melnyk', N'+380995556677', N'dmytro.melnyk@example.com', '2026-05-20'),
(N'Sofiia Kravchenko', N'+380666667788', N'sofiia.kravchenko@example.com', '2026-06-01'),
(N'Pavlo Savchenko', N'+380977778899', N'pavlo.savchenko@example.com', '2026-07-18'),
(N'Iryna Zaitseva', N'+380508889900', N'iryna.zaitseva@example.com', '2026-08-25');
INSERT INTO CustomerProfiles (CustomerId, BirthDate, [Address], BonusBalance) VALUES
(1, '1994-03-12', N'Lviv, Horodotska St, 45', 250.00),
(2, '1998-07-24', N'Kyiv, Sichovykh Striltsiv, 12', 500.00),
(3, '1990-11-02', N'Lviv, Shevchenka St, 88', 120.00),
(4, '2001-01-19', N'Dnipro, Yavornytskoho Ave, 60', 0.00),
(5, '1987-09-30', N'Odesa, Derybasivska St, 14', 340.00),
(7, '1995-05-14', N'Lviv, Franka St, 21', 610.00),
(8, '1999-12-08', N'Kharkiv, Sumska St, 35', 50.00);
INSERT INTO Managers (FullName, Email, IsActive) VALUES
(N'Oksana Pavlenko', N'oksana.mgr@store.ua', 1),
(N'Taras Lytvyn', N'taras.mgr@store.ua', 1),
(N'Nataliia Moroz', N'nataliia.mgr@store.ua', 1);
INSERT INTO Orders (CustomerId, ManagerId, OrderDate, CompletedDate, [Status], TotalAmount) VALUES
(1, 1, '2026-09-01', '2026-09-03', N'Completed', 23950.00),
(2, 1, '2026-09-05', '2026-09-07', N'Completed', 26800.00),
(3, 2, '2026-09-10', NULL, N'Processing', 15650.00),
(4, 2, '2026-09-12', '2026-09-15', N'Completed', 22890.00),
(5, 3, '2026-09-18', NULL, N'New', 21000.00),
(7, 1, '2026-09-20', '2026-09-22', N'Completed', 14400.00),
(7, 2, '2026-09-25', NULL, N'Processing', 9800.00),
(7, 3, '2026-10-01', '2026-10-04', N'Completed', 5200.00),
(2, 2, '2026-10-05', NULL, N'Cancelled', 1450.00),
(6, 1, '2026-10-08', NULL, N'New', 24900.00);
INSERT INTO OrderItems (OrderId, ProductId, Quantity, UnitPrice) VALUES
(1, 1, 1, 22500.00),
(1, 7, 1, 1450.00),
(2, 2, 1, 26800.00),
(3, 4, 1, 14500.00),
(3, 8, 1, 1150.00),
(4, 5, 1, 21000.00),
(4, 9, 1, 1890.00),
(5, 5, 1, 21000.00),
(6, 10, 2, 4600.00),
(6, 11, 1, 5200.00),
(7, 6, 1, 9800.00),
(8, 11, 1, 5200.00),
(9, 7, 1, 1450.00),
(10, 3, 1, 24900.00);
INSERT INTO Tags ([Name]) VALUES
(N'Bestseller'),
(N'For Work'),
(N'Discount'),
(N'Wireless');
INSERT INTO ProductTags (ProductId, TagId) VALUES
(1, 2), (2, 1), (2, 2), (4, 1), (5, 3),
(8, 2), (8, 4), (10, 1), (10, 4), (11, 4);
GO
