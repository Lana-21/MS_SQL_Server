USE master;
GO

ALTER DATABASE [OnlineStore] SET RECOVERY FULL;
GO

BACKUP DATABASE [OnlineStore]
TO DISK = N'C:\IT\621\MS_SQL_Server\Home9\Backup\OnlineStore_Full.bak'
WITH INIT,
     NAME = N'OnlineStore-Full Database Backup',
     STATS = 10; 
GO

--Перший блок змін
INSERT INTO Tags ([Name]) VALUES (N'Top New');
UPDATE Products
SET Price = Price + 500.00
WHERE Id = 1;
DELETE FROM ProductTags
WHERE ProductId = 11 AND TagId = 4;
SELECT * FROM Tags;
SELECT Id, [Name], Price FROM Products WHERE Id = 1;
GO

BACKUP DATABASE [OnlineStore]
TO DISK = N'C:\IT\621\MS_SQL_Server\Home9\Backup\OnlineStore_Diff.bak'
WITH DIFFERENTIAL,
     INIT,
     NAME = N'OnlineStore-Differential Database Backup',
     STATS = 10;
GO

--Другий блок змін
INSERT INTO Categories ([Name]) VALUES (N'Monitors');
UPDATE Customers
SET Phone = N'+3805050505'
WHERE Id = 1;
DELETE FROM Tags
WHERE [Name] = N'Top New';
SELECT * FROM Categories;
SELECT Id, FullName, Phone FROM Customers WHERE Id = 1;
SELECT * FROM Tags;
GO

BACKUP LOG [OnlineStore]
TO DISK = N'C:\IT\621\MS_SQL_Server\Home9\Backup\OnlineStore.trn'
WITH INIT,
     NAME = N'OnlineStore-Transaction Log Backup',
     STATS = 10;
GO


