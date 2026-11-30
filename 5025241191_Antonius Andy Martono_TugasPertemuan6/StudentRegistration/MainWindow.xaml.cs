using System.Windows;
using Microsoft.Data.SqlClient;
using StudentRegistration.Repositories;

namespace StudentRegistration;

public partial class MainWindow : Window
{
    private readonly StudentRepository _studentRepository = new();

    public MainWindow()
    {
        InitializeComponent();
        LoadStudents();
    }

    private void LoadStudents()
    {
        try
        {
            StudentDataGrid.ItemsSource = _studentRepository.GetAll();
        }
        catch (SqlException ex)
        {
            MessageBox.Show(
                $"Gagal mengambil data mahasiswa.\n\n{ex.Message}",
                "Kesalahan Database",
                MessageBoxButton.OK,
                MessageBoxImage.Error);
        }
    }

    private void RefreshButton_Click(object sender, RoutedEventArgs e)
    {
        LoadStudents();
    }
}
