# Student Registration — PBKK Pertemuan 6

| Identitas | Keterangan |
|---|---|
| Nama | Antonius Andy Martono |
| NRP | 5025241191 |
| Kelas | PBKK-C |
| Pertemuan | 6 |

## Tujuan

Membangun aplikasi desktop untuk membaca daftar mahasiswa dan program studinya dari SQL Server, memuat ulang data tanpa membuka ulang aplikasi, serta mempraktikkan relasi dan constraint pada database.

## Teknologi dan arsitektur

- **WPF dan C# (.NET 8)** untuk jendela aplikasi dan DataGrid.
- **ADO.NET dan Microsoft.Data.SqlClient** untuk akses database.
- **SQL Server Express LocalDB** dengan Windows Authentication. Demo menggunakan instance `(localdb)\MSSQLLocalDB`.

| Komponen | Tanggung jawab |
|---|---|
| [Models](./StudentRegistration/Models) | Mendefinisikan `Student` dan `Program`. Model mahasiswa menyimpan nama prodi hasil JOIN. |
| [StudentRepository.cs](./StudentRegistration/Repositories/StudentRepository.cs) | Mengambil data dengan `SqlConnection`, `SqlCommand`, dan `SqlDataReader`. Nilai opsional ditangani dengan pengecekan `DBNull`. |
| [MainWindow.xaml](./StudentRegistration/MainWindow.xaml) dan [code-behind](./StudentRegistration/MainWindow.xaml.cs) | Menampilkan DataGrid baca, memuat data saat jendela dibuka atau tombol Refresh ditekan, dan menampilkan dialog jika terjadi kesalahan SQL. |
| [StudentRegistrationDB.sql](./StudentRegistration/StudentRegistrationDB.sql) | Membuat tabel `Programs` dan `Students` dengan relasi 1:N, NIM dan kode prodi unik, serta lima prodi dan delapan mahasiswa contoh. |
| [DemoQueries.sql](./StudentRegistration/DemoQueries.sql) | Menyediakan query challenge, JOIN berdasarkan nama, uji constraint, dan skenario Refresh. |

## Setup dan cara menjalankan

Siapkan Windows, .NET 8 SDK, SQL Server Express LocalDB, dan `sqlcmd`. Dari CMD di folder `StudentRegistration`, jalankan satu per satu.

```cmd
sqllocaldb start MSSQLLocalDB
sqlcmd -S "(localdb)\MSSQLLocalDB" -E -C -b -i "StudentRegistrationDB.sql"
dotnet restore
dotnet run --no-restore
```

Untuk menjalankan lewat Visual Studio setelah database siap, buka `StudentRegistration.csproj`, lalu tekan **F5**. Jika memakai instance `.\SQLEXPRESS` sesuai modul, gunakan nama server tersebut pada perintah `sqlcmd` dan connection string di `StudentRepository.cs`.

## Demo dan hasil

### Membaca daftar mahasiswa

![DataGrid Student Registration menampilkan delapan mahasiswa](./img/read.png)

DataGrid menampilkan delapan mahasiswa, termasuk Fajar Pratama (Teknik Informatika), Gita Ramadhani (Sistem Informasi), dan Hana Putri (Teknik Elektro). Kolom Program Studi berisi nama lengkap hasil `INNER JOIN`. Tanggal lahir yang tersedia menggunakan format `dd/MM/yyyy`, sedangkan tanggal lahir Hana dan nomor telepon yang belum diisi tampil kosong.

### Memuat ulang data dengan Refresh

Pada screenshot awal, nomor telepon Hana Putri (NIM `20231008`) masih kosong. Setelah pembaruan data pada LocalDB dan klik **Refresh**, nomor `081200000008` terlihat pada baris yang sama. DataGrid tetap menampilkan delapan mahasiswa.

![Nomor telepon Hana Putri muncul setelah Refresh](./img/refresh_sesudah.png)

### Koneksi LocalDB dan struktur database

Koneksi melalui `sqlcmd` berhasil. Hasil query menunjukkan database `StudentRegistrationDB` dengan tabel `dbo.Programs` dan `dbo.Students`.

![Koneksi LocalDB dan kedua tabel](./img/database.png)

### Uji integritas data

| Pengujian | Hasil |
|---|---|
| Foreign key | INSERT dengan `ProgramId = 99` ditolak dengan pesan 547 pada `FK_Students_Programs`. |
| NIM unik | INSERT dengan NIM `20231001` ditolak dengan pesan 2627 pada `UQ_Students_NIM`. |

![Pesan SQL Server untuk pelanggaran foreign key dan NIM duplikat](./img/foreignKey_dan_NIM.png)

### Query Challenge dan Mini Assignment

| Skenario | Hasil |
|---|---|
| Challenge 1 — SELECT mahasiswa | Delapan mahasiswa ditampilkan berdasarkan ID. |
| Challenge 2 — filter prodi TI | Ahmad Rizki, Budi Santoso, dan Fajar Pratama muncul pada hasil query. |
| Challenge 3 — COUNT | `TotalMahasiswa = 8`. |
| Challenge 4 — LEFT JOIN dan GROUP BY | TI 3, SI 2, MNJ 1, TE 2, dan DKV 0. DKV tetap muncul karena LEFT JOIN mempertahankan baris prodi tanpa mahasiswa. |
| Mini Assignment — JOIN dan ORDER BY | Delapan nama terurut alfabetis dari Ahmad Rizki hingga Siti Aisyah. Fajar Pratama, Gita Ramadhani, dan Hana Putri tampil dengan program studi masing-masing. |

![Challenge 1 menampilkan delapan mahasiswa](./img/challenge1.png)

![Challenge 2 sampai 4 dan JOIN Mini Assignment](./img/challenge2-3-4-4.png)

Perintah pengujian tersedia di [DemoQueries.sql](./StudentRegistration/DemoQueries.sql).

## Referensi

- Hands-On Lab 1 — Membangun Database Student Registration dengan SQL Server.
- Hands-On Lab 2 — Membuat Aplikasi WPF + C# Terhubung SQL Server dengan ADO.NET.
- [Repository referensi Student Registration](https://github.com/AzzuraeL/student_registration).
