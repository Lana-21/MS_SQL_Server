USE Hospital;
GO

INSERT INTO dbo.Departments ([Name])
VALUES
    (N'Intensive Treatment'),
    (N'Cardiology'),
    (N'Surgery'),
    (N'Neurology');
INSERT INTO dbo.Doctors ([Name], Premium, Salary, Surname)
VALUES
    (N'Helen', 1500.00, 18000.00, N'Williams'),
    (N'John', 0.00, 15000.00, N'Smith'),
    (N'Anna', 2500.00, 22000.00, N'Brown'),
    (N'Mark', 0.00, 14000.00, N'Taylor');
INSERT INTO dbo.Specializations ([Name])
VALUES
    (N'Cardiologist'),
    (N'Surgeon'),
    (N'Neurologist'),
    (N'Therapist');
INSERT INTO dbo.DoctorsSpecializations (DoctorId, SpecializationId)
VALUES
    (1, 1), 
    (1, 4), 
    (2, 2), 
    (3, 3), 
    (4, 4); 
INSERT INTO dbo.Sponsors ([Name])
VALUES
    (N'Umbrella Corporation'),
    (N'Global Health Fund'),
    (N'MedLife Foundation');
INSERT INTO dbo.Donations (Amount, [Date], DepartmentId, SponsorId)
VALUES
    (150000.00, GETDATE() - 5, 1, 1), 
    (45000.00, GETDATE() - 12, 1, 1),  
    (200000.00, GETDATE() - 20, 2, 2), 
    (30000.00, GETDATE() - 60, 3, 3);
INSERT INTO dbo.Vacations (EndDate, StartDate, DoctorId)
VALUES
    (GETDATE() + 5, GETDATE() - 3, 2),
    (GETDATE() - 2, GETDATE() - 10, 3);
INSERT INTO dbo.Wards ([Name], DepartmentId)
VALUES
    (N'ICU-1', 1),
    (N'ICU-2', 1),
    (N'Cardio-11', 2),
    (N'Surg-21', 3),
    (N'Neuro-31', 4);
