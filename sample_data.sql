/* ============================================================
   sample_data.sql  -  run after schema.sql

   Demo logins (passwords are stored as SHA-256 hashes):
     admin      / admin123       (Admin)
     reception  / reception123   (Receptionist)
     doctor     / doctor123      (Doctor)
   ============================================================ */
USE ClinicDB;
GO

INSERT INTO dbo.Users (Username, Password, Role) VALUES
 (N'admin',     '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', N'Admin'),
 (N'reception', '5145dba3b6bda2d610d2c5c435a1c2481eefd3146b6a7e004ad73f794386e031', N'Receptionist'),
 (N'doctor',    'f348d5628621f3d8f59c8cabda0f8eb0aa7e0514a90be7571020b1336f26c113', N'Doctor');

INSERT INTO dbo.Doctors (FullName, Specialization, Phone) VALUES
 (N'Dr. Khan',  N'General', N'03001112233'),
 (N'Dr. Noor',  N'Dentist', N'03012223344'),
 (N'Dr. Ali',   N'Eye',     N'03023334455'),
 (N'Dr. Sana',  N'Child',   N'03034445566');

INSERT INTO dbo.Patients (FullName, Age, Gender, Phone) VALUES
 (N'Sara Ahmed',   28, N'Female', '03001234567'),
 (N'Ali Raza',     41, N'Male',   '03112345678'),
 (N'Hina Malik',    9, N'Female', '03213456789'),
 (N'Usman Tariq',  35, N'Male',   '03334567890'),
 (N'Ayesha Noor',  52, N'Female', '03451112223'),
 (N'Bilal Khan',   19, N'Male',   '03105556667');

/* Dates are relative to today so the dashboard always has data */
INSERT INTO dbo.Appointments (PatientID, DoctorID, AppointmentDate, Status) VALUES
 (1, 1, CAST(GETDATE() AS DATE),                 N'Booked'),
 (2, 2, CAST(GETDATE() AS DATE),                 N'Done'),
 (3, 4, CAST(DATEADD(DAY, 1, GETDATE()) AS DATE), N'Booked'),
 (4, 3, CAST(DATEADD(DAY, 2, GETDATE()) AS DATE), N'Booked'),
 (5, 1, CAST(DATEADD(DAY,-1, GETDATE()) AS DATE), N'Done'),
 (6, 2, CAST(DATEADD(DAY,-2, GETDATE()) AS DATE), N'Cancelled'),
 (2, 1, CAST(DATEADD(DAY,-3, GETDATE()) AS DATE), N'Done');

INSERT INTO dbo.Prescriptions (AppointmentID, Medicine, Dosage, Notes) VALUES
 (2, N'Paracetamol', N'1 tablet, twice a day', N'After meals'),
 (5, N'Amoxicillin', N'1 capsule, three times a day', N'Complete the full course'),
 (7, N'Cetirizine',  N'1 tablet at night', NULL);
GO
