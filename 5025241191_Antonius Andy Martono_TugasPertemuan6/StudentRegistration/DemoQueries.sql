USE StudentRegistrationDB;
GO

-- Jalankan blok yang disorot satu per satu di SSMS setelah blok USE.
-- Struktur dan data Programs
SELECT ProgramId, ProgramCode, ProgramName, IsActive FROM dbo.Programs ORDER BY ProgramId;

-- Challenge 1
SELECT * FROM dbo.Students ORDER BY StudentId;

-- Challenge 2
SELECT s.NIM, s.Name, p.ProgramName
FROM dbo.Students AS s
INNER JOIN dbo.Programs AS p ON p.ProgramId = s.ProgramId
WHERE p.ProgramCode = 'TI'
ORDER BY s.Name;

-- Challenge 3
SELECT COUNT(*) AS TotalMahasiswa FROM dbo.Students;

-- Challenge 4
SELECT p.ProgramCode, p.ProgramName, COUNT(s.StudentId) AS JumlahMahasiswa
FROM dbo.Programs AS p
LEFT JOIN dbo.Students AS s ON s.ProgramId = p.ProgramId
GROUP BY p.ProgramId, p.ProgramCode, p.ProgramName
ORDER BY p.ProgramId;

-- Mini Assignment
SELECT s.NIM, s.Name, p.ProgramName, s.BirthDate, s.PhoneNumber
FROM dbo.Students AS s
INNER JOIN dbo.Programs AS p ON p.ProgramId = s.ProgramId
ORDER BY s.Name;

-- Uji FK. Pada database lab, SQL Server harus menghasilkan error 547.
-- Transaksi memastikan data demo tidak tersimpan jika kondisi lab berbeda.
/*
BEGIN TRANSACTION;
INSERT INTO dbo.Students (NIM, Name, ProgramId)
VALUES ('20231099', 'Test Student', 99);
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
*/

-- Uji UNIQUE. Pada database lab, SQL Server harus menghasilkan error 2627.
/*
BEGIN TRANSACTION;
INSERT INTO dbo.Students (NIM, Name, ProgramId)
SELECT '20231001', 'Mahasiswa Duplikat', ProgramId
FROM dbo.Programs WHERE ProgramCode = 'TI';
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
*/

-- Demo Refresh. Jalankan blok UPDATE lalu klik Refresh di aplikasi.
/*
UPDATE dbo.Students
SET PhoneNumber = '081200000008', UpdatedAt = SYSDATETIME()
WHERE NIM = '20231008';
*/

-- Pulihkan nomor telepon demo pada data bawaan sesudah screenshot.
/*
UPDATE dbo.Students
SET PhoneNumber = NULL, UpdatedAt = NULL
WHERE NIM = '20231008' AND PhoneNumber = '081200000008';
*/
