using Microsoft.Data.SqlClient;
using StudentRegistration.Models;

namespace StudentRegistration.Repositories;

public class StudentRepository
{
    private const string ConnectionString =
        @"Server=(localdb)\MSSQLLocalDB; Database=StudentRegistrationDB; Trusted_Connection=True; TrustServerCertificate=True;";

    public List<Student> GetAll()
    {
        const string sql = """
            SELECT s.StudentId, s.NIM, s.Name, s.ProgramId, p.ProgramName,
                   s.BirthDate, s.Address, s.PhoneNumber, s.CreatedAt, s.UpdatedAt
            FROM dbo.Students AS s
            INNER JOIN dbo.Programs AS p ON s.ProgramId = p.ProgramId
            ORDER BY s.StudentId;
            """;

        using var connection = new SqlConnection(ConnectionString);
        using var command = new SqlCommand(sql, connection);
        connection.Open();
        using var reader = command.ExecuteReader();

        var studentId = reader.GetOrdinal("StudentId");
        var nim = reader.GetOrdinal("NIM");
        var name = reader.GetOrdinal("Name");
        var programId = reader.GetOrdinal("ProgramId");
        var programName = reader.GetOrdinal("ProgramName");
        var birthDate = reader.GetOrdinal("BirthDate");
        var address = reader.GetOrdinal("Address");
        var phoneNumber = reader.GetOrdinal("PhoneNumber");
        var createdAt = reader.GetOrdinal("CreatedAt");
        var updatedAt = reader.GetOrdinal("UpdatedAt");

        var students = new List<Student>();
        while (reader.Read())
        {
            students.Add(new Student
            {
                StudentId = reader.GetInt32(studentId),
                NIM = reader.GetString(nim),
                Name = reader.GetString(name),
                ProgramId = reader.GetInt32(programId),
                ProgramName = reader.GetString(programName),
                BirthDate = reader.IsDBNull(birthDate) ? null : reader.GetDateTime(birthDate),
                Address = reader.IsDBNull(address) ? string.Empty : reader.GetString(address),
                PhoneNumber = reader.IsDBNull(phoneNumber) ? string.Empty : reader.GetString(phoneNumber),
                CreatedAt = reader.GetDateTime(createdAt),
                UpdatedAt = reader.IsDBNull(updatedAt) ? null : reader.GetDateTime(updatedAt)
            });
        }

        return students;
    }
}
