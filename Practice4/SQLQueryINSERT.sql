USE Hospital2;
GO

INSERT INTO dbo.Departments ([Name], Building)
VALUES
    (N'Intensive Treatment', 1),
    (N'Cardiology', 2),
    (N'Surgery', 2),
    (N'Neurology', 3);
INSERT INTO dbo.Doctors ([Name], Premium, Salary, Surname)
VALUES
    (N'Helen', 1500.00, 18000.00, N'Williams'),
    (N'John', 0.00, 15000.00, N'Smith'),
    (N'Anna', 2500.00, 22000.00, N'Brown'),
    (N'Mark', 0.00, 14000.00, N'Taylor');
INSERT INTO dbo.Wards ([Name], Places, DepartmentId)
VALUES
    (N'ICU-1', 6, 1),
    (N'ICU-2', 4, 1),
    (N'Cardio-11', 8, 2),
    (N'Surg-21', 10, 3),
    (N'Neuro-31', 6, 4);
INSERT INTO dbo.Examinations ([Name])
VALUES
    (N'Ultrasound'),
    (N'MRT'),
    (N'Scan'),
    (N'ECG');
INSERT INTO dbo.DoctorsExaminations (StartTime, EndTime, DoctorId, ExaminationId, WardId)
VALUES
    ('09:00:00', '09:45:00', 1, 4, 3),
    ('10:30:00', '11:15:00', 2, 1, 4),
    ('13:00:00', '14:00:00', 3, 2, 5),
    ('15:15:00', '15:45:00', 4, 3, 1);

UPDATE dbo.Wards
SET Places = 14
WHERE [Name] = N'ICU-2';
UPDATE dbo.Wards
SET Places = 16
WHERE [Name] = N'Neuro-31';