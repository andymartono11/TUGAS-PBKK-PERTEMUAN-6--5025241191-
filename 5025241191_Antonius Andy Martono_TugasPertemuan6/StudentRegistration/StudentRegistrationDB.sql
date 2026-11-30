USE master;
GO

IF DB_ID(N'StudentRegistrationDB') IS NULL
    CREATE DATABASE StudentRegistrationDB;
GO

USE StudentRegistrationDB;
GO

SET XACT_ABORT ON;
BEGIN TRANSACTION;

IF OBJECT_ID(N'dbo.Programs', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Programs
    (
        ProgramId INT IDENTITY(1,1) CONSTRAINT PK_Programs PRIMARY KEY,
        ProgramCode VARCHAR(20) NOT NULL CONSTRAINT UQ_Programs_ProgramCode UNIQUE,
        ProgramName VARCHAR(100) NOT NULL,
        IsActive BIT NOT NULL CONSTRAINT DF_Programs_IsActive DEFAULT 1,
        CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Programs_CreatedAt DEFAULT SYSDATETIME()
    );
END;

IF OBJECT_ID(N'dbo.Students', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Students
    (
        StudentId INT IDENTITY(1,1) CONSTRAINT PK_Students PRIMARY KEY,
        NIM VARCHAR(20) NOT NULL CONSTRAINT UQ_Students_NIM UNIQUE,
        Name VARCHAR(100) NOT NULL,
        ProgramId INT NOT NULL,
        BirthDate DATE NULL,
        Address VARCHAR(250) NULL,
        PhoneNumber VARCHAR(20) NULL,
        CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Students_CreatedAt DEFAULT SYSDATETIME(),
        UpdatedAt DATETIME2 NULL,
        CONSTRAINT FK_Students_Programs FOREIGN KEY (ProgramId)
            REFERENCES dbo.Programs(ProgramId)
    );
END;

INSERT INTO dbo.Programs (ProgramCode, ProgramName)
SELECT seed.ProgramCode, seed.ProgramName
FROM (VALUES
    ('TI', 'Teknik Informatika'),
    ('SI', 'Sistem Informasi'),
    ('MNJ', 'Manajemen'),
    ('TE', 'Teknik Elektro'),
    ('DKV', 'Desain Komunikasi Visual')
) AS seed (ProgramCode, ProgramName)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Programs AS p WHERE p.ProgramCode = seed.ProgramCode
);

INSERT INTO dbo.Students (NIM, Name, ProgramId, BirthDate, Address, PhoneNumber)
SELECT seed.NIM, seed.Name, p.ProgramId, seed.BirthDate, seed.Address, seed.PhoneNumber
FROM (VALUES
    ('20231001', 'Ahmad Rizki', 'TI', '20030312', 'Jl. Merdeka No. 123, Surabaya', '081234567890'),
    ('20231002', 'Siti Aisyah', 'SI', '20040721', 'Jl. Diponegoro No. 45, Surabaya', '082233445566'),
    ('20231003', 'Budi Santoso', 'TI', '20031105', 'Jl. Ahmad Yani No. 10, Surabaya', '081355667788'),
    ('20231004', 'Citra Lestari', 'MNJ', '20040118', 'Jl. Darmo No. 20, Surabaya', '089900112233'),
    ('20231005', 'Dimas Prayoga', 'TE', '20030927', 'Jl. Raya ITS, Surabaya', '081288776655'),
    -- Mini Assignment
    ('20231006', 'Fajar Pratama', 'TI', '20040514', NULL, NULL),
    ('20231007', 'Gita Ramadhani', 'SI', '20040809', NULL, NULL),
    ('20231008', 'Hana Putri', 'TE', NULL, NULL, NULL)
) AS seed (NIM, Name, ProgramCode, BirthDate, Address, PhoneNumber)
INNER JOIN dbo.Programs AS p ON p.ProgramCode = seed.ProgramCode
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Students AS s WHERE s.NIM = seed.NIM
);

COMMIT TRANSACTION;
GO
