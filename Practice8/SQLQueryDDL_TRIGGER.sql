USE SportStore;
GO

CREATE TRIGGER trg_BlockAlterDrop
ON DATABASE
FOR DROP_TABLE, ALTER_TABLE
AS
BEGIN
    PRINT 'ALTER and DROP prohibited for tables';
    ROLLBACK;
END
GO