using System;
using System.Data;

namespace ConexionDB
{
    internal class Program
    {
        static void Main(string[] args)
        {
            string connectionString = "Data Source=.;Initial Catalog=TuDB;Integrated Security=True";
            DatabaseManager db = new DatabaseManager(connectionString);

            Console.WriteLine("=== Sistema de Base de Datos ===");
            Console.WriteLine();

            try
            {
                // SELECT
                Console.WriteLine("1. SELECT:");
                DataSet resultado = db.ExecuteSelect("SELECT * FROM Usuarios");
                Console.WriteLine($"Filas encontradas: {resultado.Tables[0].Rows.Count}");
                Console.WriteLine();

                // INSERT
                Console.WriteLine("2. INSERT:");
                int insertadas = db.Insertar("Usuarios", "Nombre, Email", "'Juan', 'juan@email.com'");
                Console.WriteLine($"Filas insertadas: {insertadas}");
                Console.WriteLine();

                // UPDATE
                Console.WriteLine("3. UPDATE:");
                int actualizadas = db.Update("Usuarios", "Nombre = 'Juan Updated'", "ID = 1");
                Console.WriteLine($"Filas actualizadas: {actualizadas}");
                Console.WriteLine();

                // DELETE
                Console.WriteLine("4. DELETE:");
                int eliminadas = db.Delete("Usuarios", "ID > 100");
                Console.WriteLine($"Filas eliminadas: {eliminadas}");
                Console.WriteLine();

                // Mostrar log
                Console.WriteLine("=== LOG ===");
                Console.WriteLine(File.ReadAllText("log.txt"));
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Error: {ex.Message}");
            }

            Console.WriteLine("Presione una tecla para salir...");
            Console.ReadKey();
        }
    }
}
