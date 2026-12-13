USE master;
GO

ALTER DATABASE [OnlineStore] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO

RESTORE DATABASE [OnlineStore]
FROM DISK = N'C:\IT\621\MS_SQL_Server\Home9\Backup\OnlineStore_Full.bak'
WITH REPLACE,    
     NORECOVERY, 
     STATS = 10;
GO

RESTORE DATABASE [OnlineStore]
FROM DISK = N'C:\IT\621\MS_SQL_Server\Home9\Backup\OnlineStore_Diff.bak'
WITH NORECOVERY, 
     STATS = 10;
GO

RESTORE LOG [OnlineStore]
FROM DISK = N'C:\IT\621\MS_SQL_Server\Home9\Backup\OnlineStore.trn'
WITH RECOVERY, 
     STATS = 10;
GO