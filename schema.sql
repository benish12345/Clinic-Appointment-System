/* ============================================================
   Clinic / Doctor Appointment System  -  schema.sql
   Run this first in SSMS (SQL Server Express).
   ============================================================ */
IF DB_ID(N'ClinicDB') IS NULL
    CREATE DATABASE ClinicDB;
GO
USE ClinicDB;
GO

/* Drop in dependency order so the script can be re-run */
IF OBJECT_ID(N'dbo.Prescriptions', N'U') IS NOT NULL DROP TABLE dbo.Prescriptions;
IF OBJECT_ID(N'dbo.Appointments',  N'U') IS NOT NULL DROP TABLE dbo.Appointments;
IF OBJECT_ID(N'dbo.Patients',      N'U') IS NOT NULL DROP TABLE dbo.Patients;
IF OBJECT_ID(N'dbo.Doctors',       N'U') IS NOT NULL DROP TABLE dbo.Doctors;
IF OBJECT_ID(N'dbo.Users',         N'U') IS NOT NULL DROP TABLE dbo.Users;
GO

CREATE TABLE dbo.Users (
    UserID    INT IDENTITY(1,1) CONSTRAINT PK_Users PRIMARY KEY,
    Username  NVARCHAR(50)  NOT NULL CONSTRAINT UQ_Users_Username UNIQUE,
    Password  CHAR(64)      NOT NULL,              -- SHA-256 hash (hex), never plain text
    Role      NVARCHAR(20)  NOT NULL
              CONSTRAINT CK_Users_Role CHECK (Role IN (N'Admin', N'Receptionist', N'Doctor'))
);

CREATE TABLE dbo.Doctors (
    DoctorID       INT IDENTITY(1,1) CONSTRAINT PK_Doctors PRIMARY KEY,
    FullName       NVARCHAR(100) NOT NULL,
    Specialization NVARCHAR(50)  NOT NULL,
    Phone          NVARCHAR(15)  NULL
);

CREATE TABLE dbo.Patients (
    PatientID INT IDENTITY(1,1) CONSTRAINT PK_Patients PRIMARY KEY,
    FullName  NVARCHAR(100) NOT NULL,
    Age       INT           NOT NULL CONSTRAINT CK_Patients_Age CHECK (Age BETWEEN 0 AND 120),
    Gender    NVARCHAR(10)  NOT NULL
              CONSTRAINT CK_Patients_Gender CHECK (Gender IN (N'Male', N'Female', N'Other')),
    Phone     CHAR(11)      NOT NULL
);

CREATE TABLE dbo.Appointments (
    AppointmentID   INT IDENTITY(1,1) CONSTRAINT PK_Appointments PRIMARY KEY,
    PatientID       INT  NOT NULL
                    CONSTRAINT FK_Appointments_Patients REFERENCES dbo.Patients(PatientID),
    DoctorID        INT  NOT NULL
                    CONSTRAINT FK_Appointments_Doctors  REFERENCES dbo.Doctors(DoctorID),
    AppointmentDate DATE NOT NULL,
    Status          NVARCHAR(15) NOT NULL CONSTRAINT DF_Appointments_Status DEFAULT N'Booked'
                    CONSTRAINT CK_Appointments_Status CHECK (Status IN (N'Booked', N'Done', N'Cancelled'))
);

CREATE TABLE dbo.Prescriptions (
    PrescriptionID INT IDENTITY(1,1) CONSTRAINT PK_Prescriptions PRIMARY KEY,
    AppointmentID  INT NOT NULL
                   CONSTRAINT FK_Prescriptions_Appointments
                   REFERENCES dbo.Appointments(AppointmentID) ON DELETE CASCADE,
    Medicine       NVARCHAR(100) NOT NULL,
    Dosage         NVARCHAR(100) NULL,
    Notes          NVARCHAR(200) NULL
);
GO

CREATE INDEX IX_Appointments_Date   ON dbo.Appointments(AppointmentDate);
CREATE INDEX IX_Appointments_Doctor ON dbo.Appointments(DoctorID);
GO
